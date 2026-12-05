import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/security/security_service.dart';
import 'package:ms_companion/core/security/vault_crypto_service.dart';

void main() {
  group('VaultCryptoService (AES-256-GCM + HKDF-SHA256)', () {
    final masterKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));

    test('encrypts and decrypts payloads with unique salt/nonce per encryption',
        () {
      final plain = Uint8List.fromList(utf8.encode('MRI lumbar report PDF bytes'));
      final env1 = VaultCryptoService.encryptBytes(
        plaintext: plain,
        masterKeyBytes: masterKey,
      );
      final env2 = VaultCryptoService.encryptBytes(
        plaintext: plain,
        masterKeyBytes: masterKey,
      );

      expect(VaultCryptoService.isEncryptedEnvelope(env1), isTrue);
      expect(VaultCryptoService.isEncryptedEnvelope(env2), isTrue);
      expect(env1, isNot(equals(env2)));

      final dec1 = VaultCryptoService.decryptBytes(
        envelope: env1,
        masterKeyBytes: masterKey,
      );
      final dec2 = VaultCryptoService.decryptBytes(
        envelope: env2,
        masterKeyBytes: masterKey,
      );
      expect(dec1, equals(plain));
      expect(dec2, equals(plain));
    });

    test('rejects tampered ciphertext, tag, wrong key, or wrong AAD', () {
      final plain = Uint8List.fromList(utf8.encode('Sensitive lab summary'));
      final aad = Uint8List.fromList(utf8.encode('vault_doc_v1'));
      final env = VaultCryptoService.encryptBytes(
        plaintext: plain,
        masterKeyBytes: masterKey,
        associatedData: aad,
      );

      // Flip a bit in ciphertext/tag region.
      final tampered = Uint8List.fromList(env);
      tampered[tampered.length - 5] ^= 0x01;
      expect(
        () => VaultCryptoService.decryptBytes(
          envelope: tampered,
          masterKeyBytes: masterKey,
          associatedData: aad,
        ),
        throwsA(anything),
      );

      // Wrong master key fails authentication.
      final wrongKey = Uint8List.fromList(List<int>.filled(32, 99));
      expect(
        () => VaultCryptoService.decryptBytes(
          envelope: env,
          masterKeyBytes: wrongKey,
          associatedData: aad,
        ),
        throwsA(anything),
      );

      // Wrong associated data fails authentication.
      expect(
        () => VaultCryptoService.decryptBytes(
          envelope: env,
          masterKeyBytes: masterKey,
          associatedData: Uint8List.fromList(utf8.encode('wrong_aad')),
        ),
        throwsA(anything),
      );
    });

    test('writes opaque .msv files, decrypts, migrates plaintext, and zeroes on delete',
        () async {
      final tmp = await Directory.systemTemp.createTemp('ms_vault_crypto_test_');
      try {
        final vaultDir = Directory('${tmp.path}/vault');
        final rawFile = File('${tmp.path}/secret_mri.pdf');
        await rawFile.writeAsBytes(utf8.encode('Confidential scan data'));

        final encFile = await VaultCryptoService.writeEncryptedFile(
          sourceFile: rawFile,
          vaultDir: vaultDir,
          masterKeyBytes: masterKey,
        );
        expect(encFile.path.endsWith('.msv'), isTrue);
        expect(encFile.path.contains('secret_mri'), isFalse);

        final rawOnDisk = await encFile.readAsBytes();
        expect(VaultCryptoService.isEncryptedEnvelope(rawOnDisk), isTrue);
        expect(
          utf8.decode(rawOnDisk, allowMalformed: true),
          isNot(contains('Confidential scan data')),
        );

        final decrypted = await VaultCryptoService.readDecryptedFile(
          file: encFile,
          masterKeyBytes: masterKey,
        );
        expect(utf8.decode(decrypted), 'Confidential scan data');

        // Legacy plaintext migration encrypts and deletes original file.
        final legacyPlain = File('${vaultDir.path}/legacy_note.pdf');
        await legacyPlain.writeAsBytes(utf8.encode('Legacy lab PDF'));
        final migrated = await VaultCryptoService.migratePlaintextFile(
          file: legacyPlain,
          vaultDir: vaultDir,
          masterKeyBytes: masterKey,
        );
        expect(await legacyPlain.exists(), isFalse);
        expect(migrated.path.endsWith('.msv'), isTrue);
        expect(
          utf8.decode(
            await VaultCryptoService.readDecryptedFile(
              file: migrated,
              masterKeyBytes: masterKey,
            ),
          ),
          'Legacy lab PDF',
        );

        await VaultCryptoService.secureDeleteFile(encFile);
        expect(await encFile.exists(), isFalse);
      } finally {
        if (await tmp.exists()) {
          await tmp.delete(recursive: true);
        }
      }
    });
  });

  group('SecurityService key validation, PBKDF2 v2, and lockout backoff', () {
    test('validates and generates 256-bit hex keys', () {
      final key = SecurityService.generateHexKey();
      expect(key.length, 64);
      expect(SecurityService.isValidHexKey(key), isTrue);
      expect(SecurityService.isValidHexKey('too-short'), isFalse);
      expect(SecurityService.isValidHexKey('z' * 64), isFalse);
    });

    test('hashes PIN with 210k PBKDF2 v2 and remains backwards-compatible with v1 & legacy hashes',
        () {
      final salt = List<int>.generate(32, (i) => i + 3);
      final v2 = SecurityService.hashPinWithPbkdf2('4829', saltBytes: salt);
      expect(v2, startsWith('pbkdf2_v2:210000:'));
      expect(SecurityService.verifyPinHash('4829', v2), isTrue);
      expect(SecurityService.verifyPinHash('0000', v2), isFalse);

      // Legacy SHA-256 static salt format still verifies.
      final legacySha = sha256.convert(utf8.encode('ms_companion_salt:4829')).toString();
      expect(SecurityService.verifyPinHash('4829', legacySha), isTrue);
      expect(SecurityService.verifyPinHash('9999', legacySha), isFalse);
    });

    test('enforces escalating lockout durations', () {
      expect(SecurityService.computeLockoutDuration(1), Duration.zero);
      expect(SecurityService.computeLockoutDuration(4), Duration.zero);
      expect(
        SecurityService.computeLockoutDuration(5),
        const Duration(seconds: 30),
      );
      expect(
        SecurityService.computeLockoutDuration(8),
        const Duration(minutes: 2),
      );
      expect(
        SecurityService.computeLockoutDuration(10),
        const Duration(minutes: 5),
      );
    });
  });
}
