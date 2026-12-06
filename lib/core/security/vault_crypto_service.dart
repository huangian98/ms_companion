import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:pointycastle/export.dart';

/// Envelope authenticated encryption (HKDF-SHA256 + AES-256-GCM) for
/// Health Vault documents and secure temporary file cleanup.
///
/// Format (`MSV1`):
/// `[4B magic "MSV1"][16B salt][12B nonce][ciphertext + 16B GCM auth tag]`
class VaultCryptoService {
  static const List<int> _magic = [0x4D, 0x53, 0x56, 0x31]; // "MSV1"
  static const int _saltLen = 16;
  static const int _nonceLen = 12;
  static const int _macBitLen = 128;
  static const int _tagLen = 16;
  static const int maxImportBytes = 25 * 1024 * 1024;
  static const int _chunkSize = 64 * 1024;
  static const int _headerLen = 4 + _saltLen + _nonceLen;
  static final Uint8List _hkdfInfo =
      Uint8List.fromList(utf8.encode('ms_companion:vault_file:v1'));

  static Uint8List _randomBytes(int length) {
    final rng = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => rng.nextInt(256)),
    );
  }

  /// Derives a unique 256-bit per-file AES key via RFC 5869 HKDF-SHA256.
  static Uint8List _deriveFileKey({
    required Uint8List masterKeyBytes,
    required Uint8List salt,
  }) {
    final hkdf = HKDFKeyDerivator(SHA256Digest());
    hkdf.init(HkdfParameters(masterKeyBytes, 32, salt, _hkdfInfo));
    final key = Uint8List(32);
    hkdf.deriveKey(null, 0, key, 0);
    return key;
  }

  static bool isEncryptedEnvelope(Uint8List bytes) {
    if (bytes.length < _headerLen + _tagLen) return false;
    for (var i = 0; i < _magic.length; i++) {
      if (bytes[i] != _magic[i]) return false;
    }
    return true;
  }

  /// Encrypts [plaintext] into an authenticated `MSV1` AES-256-GCM envelope.
  static Uint8List encryptBytes({
    required Uint8List plaintext,
    required Uint8List masterKeyBytes,
    Uint8List? associatedData,
  }) {
    if (masterKeyBytes.length != 32) {
      throw ArgumentError.value(
        masterKeyBytes.length,
        'masterKeyBytes.length',
        'Master key must be 32 bytes (256 bits).',
      );
    }

    final salt = _randomBytes(_saltLen);
    final nonce = _randomBytes(_nonceLen);
    final fileKey = _deriveFileKey(masterKeyBytes: masterKeyBytes, salt: salt);

    try {
      final cipher = GCMBlockCipher(AESEngine())
        ..init(
          true,
          AEADParameters(
            KeyParameter(fileKey),
            _macBitLen,
            nonce,
            associatedData ?? Uint8List(0),
          ),
        );

      final out = Uint8List(
        _headerLen + cipher.getOutputSize(plaintext.length),
      );
      out.setRange(0, _magic.length, _magic);
      out.setRange(_magic.length, _magic.length + _saltLen, salt);
      out.setRange(
        _magic.length + _saltLen,
        _headerLen,
        nonce,
      );

      final written = cipher.processBytes(
        plaintext,
        0,
        plaintext.length,
        out,
        _headerLen,
      );
      final finalWritten = cipher.doFinal(out, _headerLen + written);
      return Uint8List.sublistView(out, 0, _headerLen + written + finalWritten);
    } finally {
      fileKey.fillRange(0, fileKey.length, 0);
    }
  }

  /// Decrypts an `MSV1` envelope and verifies its 128-bit GCM authentication tag.
  static Uint8List decryptBytes({
    required Uint8List envelope,
    required Uint8List masterKeyBytes,
    Uint8List? associatedData,
  }) {
    if (masterKeyBytes.length != 32) {
      throw ArgumentError.value(
        masterKeyBytes.length,
        'masterKeyBytes.length',
        'Master key must be 32 bytes (256 bits).',
      );
    }
    if (!isEncryptedEnvelope(envelope)) {
      throw const FormatException('Invalid or corrupted encrypted vault file.');
    }

    final salt = Uint8List.sublistView(
      envelope,
      _magic.length,
      _magic.length + _saltLen,
    );
    final nonce = Uint8List.sublistView(
      envelope,
      _magic.length + _saltLen,
      _headerLen,
    );
    final ciphertext = Uint8List.sublistView(envelope, _headerLen);
    final fileKey = _deriveFileKey(masterKeyBytes: masterKeyBytes, salt: salt);

    try {
      final cipher = GCMBlockCipher(AESEngine())
        ..init(
          false,
          AEADParameters(
            KeyParameter(fileKey),
            _macBitLen,
            nonce,
            associatedData ?? Uint8List(0),
          ),
        );

      final out = Uint8List(cipher.getOutputSize(ciphertext.length));
      final written = cipher.processBytes(
        ciphertext,
        0,
        ciphertext.length,
        out,
        0,
      );
      final finalWritten = cipher.doFinal(out, written);
      return Uint8List.sublistView(out, 0, written + finalWritten);
    } finally {
      fileKey.fillRange(0, fileKey.length, 0);
    }
  }

  /// Generates a random opaque hex filename (`<32 hex chars>.msv`) so
  /// original document names are not leaked on the filesystem.
  static String generateOpaqueFileName() {
    final bytes = _randomBytes(16);
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '$hex.msv';
  }

  /// Reads [sourceFile], encrypts it off the UI thread, and writes to an opaque `.msv` file in [vaultDir].
  static Future<File> writeEncryptedFile({
    required File sourceFile,
    required Directory vaultDir,
    required Uint8List masterKeyBytes,
  }) async {
    if (await sourceFile.length() > maxImportBytes) {
      throw const VaultFileTooLarge();
    }
    await vaultDir.create(recursive: true);
    final destination = File(p.join(vaultDir.path, generateOpaqueFileName()));
    final key = Uint8List.fromList(masterKeyBytes);
    try {
      await Isolate.run(() {
        try {
          _transformFile(sourceFile, destination, key, encrypt: true);
        } finally {
          key.fillRange(0, key.length, 0);
        }
      });
      return destination;
    } catch (_) {
      await secureDeleteFile(destination);
      rethrow;
    }
  }

  /// Writes a temporary share copy without loading the whole file into memory.
  /// The caller owns deletion of the successful output.
  static Future<void> decryptToFile({
    required File file,
    required File destination,
    required Uint8List masterKeyBytes,
  }) async {
    final key = Uint8List.fromList(masterKeyBytes);
    try {
      await Isolate.run(() {
        try {
          _transformFile(file, destination, key, encrypt: false);
        } finally {
          key.fillRange(0, key.length, 0);
        }
      });
    } catch (_) {
      await secureDeleteFile(destination);
      rethrow;
    }
  }

  static void _transformFile(
    File source,
    File destination,
    Uint8List masterKey, {
    required bool encrypt,
  }) {
    if (masterKey.length != 32) {
      throw ArgumentError('Master key must be 32 bytes.');
    }

    final input = source.openSync();
    Uint8List? fileKey;
    try {
      final length = input.lengthSync();
      final header = encrypt
          ? Uint8List.fromList([
              ..._magic,
              ..._randomBytes(_saltLen),
              ..._randomBytes(_nonceLen),
            ])
          : input.readSync(_headerLen);
      final hasMagic =
          header.length >= _magic.length &&
          _magic.indexed.every((byte) => header[byte.$1] == byte.$2);
      if (!encrypt && !hasMagic) {
        if (source.path.endsWith('.msv')) {
          throw const FormatException('Invalid encrypted Vault file.');
        }
        // Older installations can still have unencrypted source documents.
        source.copySync(destination.path);
        return;
      }
      if (!encrypt && length < _headerLen + _tagLen) {
        throw const FormatException('Truncated encrypted Vault file.');
      }

      final salt = Uint8List.sublistView(
        header,
        _magic.length,
        _magic.length + _saltLen,
      );
      final nonce = Uint8List.sublistView(header, _magic.length + _saltLen);
      fileKey = _deriveFileKey(masterKeyBytes: masterKey, salt: salt);
      final cipher = GCMBlockCipher(AESEngine())
        ..init(
          encrypt,
          AEADParameters(
            KeyParameter(fileKey),
            _macBitLen,
            nonce,
            Uint8List(0),
          ),
        );
      final output = destination.openSync(mode: FileMode.write);
      try {
        if (encrypt) output.writeFromSync(header);
        final inputBuffer = Uint8List(_chunkSize);
        final outputBuffer = Uint8List(_chunkSize + 2 * _tagLen);
        var processed = 0;
        while (true) {
          final count = input.readIntoSync(inputBuffer);
          if (count == 0) break;
          processed += count;
          if (encrypt && processed > maxImportBytes) {
            throw const VaultFileTooLarge();
          }
          final written = cipher.processBytes(
            inputBuffer,
            0,
            count,
            outputBuffer,
            0,
          );
          output.writeFromSync(outputBuffer, 0, written);
        }
        final last = cipher.doFinal(outputBuffer, 0);
        output.writeFromSync(outputBuffer, 0, last);
        output.flushSync();
      } finally {
        output.closeSync();
      }
    } finally {
      fileKey?.fillRange(0, fileKey.length, 0);
      input.closeSync();
    }
  }

  /// Reads and decrypts a vault file off the UI thread (supports legacy plaintext files transparently).
  static Future<Uint8List> readDecryptedFile({
    required File file,
    required Uint8List masterKeyBytes,
  }) async {
    final raw = await file.readAsBytes();
    if (!isEncryptedEnvelope(raw)) {
      return raw;
    }
    final keyCopy = Uint8List.fromList(masterKeyBytes);
    return Isolate.run(() {
      try {
        return decryptBytes(envelope: raw, masterKeyBytes: keyCopy);
      } finally {
        keyCopy.fillRange(0, keyCopy.length, 0);
      }
    });
  }

  /// Migrates an unencrypted legacy vault file to `.msv` off the UI thread and securely deletes the original.
  static Future<File> migratePlaintextFile({
    required File file,
    required Directory vaultDir,
    required Uint8List masterKeyBytes,
  }) async {
    final raw = await file.readAsBytes();
    if (isEncryptedEnvelope(raw)) {
      return file;
    }
    final keyCopy = Uint8List.fromList(masterKeyBytes);
    final encrypted = await Isolate.run(() {
      try {
        return encryptBytes(plaintext: raw, masterKeyBytes: keyCopy);
      } finally {
        keyCopy.fillRange(0, keyCopy.length, 0);
      }
    });
    final dest = File(p.join(vaultDir.path, generateOpaqueFileName()));
    await dest.writeAsBytes(encrypted, flush: true);
    await secureDeleteFile(file);
    return dest;
  }

  /// Overwrites file bytes with zeros before unlinking from disk.
  static Future<void> secureDeleteFile(File file) async {
    try {
      if (!await file.exists()) return;
      final length = await file.length();
      if (length > 0) {
        final raf = await file.open(mode: FileMode.writeOnlyAppend);
        try {
          await raf.setPosition(0);
          final chunk = Uint8List(length > 65536 ? 65536 : length);
          var remaining = length;
          while (remaining > 0) {
            final toWrite = remaining > chunk.length ? chunk.length : remaining;
            await raf.writeFrom(chunk, 0, toWrite);
            remaining -= toWrite;
          }
          await raf.flush();
        } finally {
          await raf.close();
        }
      }
      await file.delete();
    } catch (_) {
      try {
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }
  }
}

class VaultFileTooLarge implements Exception {
  const VaultFileTooLarge();
}
