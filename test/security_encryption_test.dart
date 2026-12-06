import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/core/security/lock_screen.dart';
import 'package:ms_companion/core/security/security_service.dart';
import 'package:ms_companion/core/security/vault_crypto_service.dart';

class _TrackingSecurityService extends SecurityService {
  _TrackingSecurityService({
    required this.biometricAvailable,
    this.pinToMatch,
  });

  final bool biometricAvailable;
  final String? pinToMatch;
  int authenticateCalls = 0;

  @override
  Future<Duration> getPinLockoutRemaining({DateTime? now}) async => Duration.zero;

  @override
  Future<bool> canUseBiometrics() async => biometricAvailable;

  @override
  Future<bool> authenticateBiometric() async {
    authenticateCalls++;
    return true;
  }

  @override
  Future<({bool valid, Duration lockoutRemaining})> verifyPinWithLockout(
    String pin, {
    DateTime? now,
  }) async {
    return (
      valid: pinToMatch != null && pin == pinToMatch,
      lockoutRemaining: Duration.zero,
    );
  }
}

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

  group('LockScreen behavior', () {
    testWidgets(
        'renders PIN unlock without auto-invoking OS biometric/passcode prompt',
        (tester) async {
      final sec = _TrackingSecurityService(
        biometricAvailable: true,
        pinToMatch: '1234',
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            securityServiceProvider.overrideWithValue(sec),
            initialLockEnabledProvider.overrideWithValue(true),
          ],
          child: const MaterialApp(home: LockScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('MS Companion Locked'), findsOneWidget);
      expect(find.text('Unlock with PIN'), findsOneWidget);
      expect(find.text('Use Biometrics'), findsOneWidget);
      expect(sec.authenticateCalls, 0);

      // Explicit tap invokes biometrics.
      await tester.tap(find.text('Use Biometrics'));
      await tester.pumpAndSettle();
      expect(sec.authenticateCalls, 1);
    });
  });

  test(
    'rotation recovers before and after SQLCipher changes the key',
    () async {
      FlutterSecureStorage.setMockInitialValues({});
      final service = SecurityService();
      var liveKey = await service.openDatabase(
        open: (key) async => key,
        acceptsKey: (_) async => false,
      );
      final initialKey = liveKey;

      await expectLater(
        service.rotateDatabaseKey(
          rekey: (_) async => throw StateError('Interrupted before rekey'),
          acceptsKey: (key) async => key == liveKey,
        ),
        throwsStateError,
      );
      expect(
        await service.openDatabase(
          open: (key) async => key,
          acceptsKey: (key) async => key == liveKey,
        ),
        initialKey,
      );

      await expectLater(
        service.rotateDatabaseKey(
          rekey: (key) async {
            liveKey = key;
            throw StateError('Interrupted after rekey');
          },
          acceptsKey: (key) async => key == liveKey,
        ),
        throwsStateError,
      );
      expect(liveKey, isNot(initialKey));
      expect(
        await service.openDatabase(
          open: (key) async => key,
          acceptsKey: (key) async => key == liveKey,
        ),
        liveKey,
      );
    },
  );

  test(
    'Vault streaming remains compatible and removes unauthenticated output',
    () async {
      final folder = await Directory.systemTemp.createTemp();
      addTearDown(() => folder.delete(recursive: true));
      final source = File('${folder.path}/scan.pdf');
      final output = File('${folder.path}/output.pdf');
      final vault = Directory('${folder.path}/vault');
      final key = Uint8List(32);
      final bytes = Uint8List.fromList(
        List<int>.generate(2 * 65536 + 3, (i) => i % 251),
      );
      await source.writeAsBytes(bytes);

      final encrypted = await VaultCryptoService.writeEncryptedFile(
        sourceFile: source,
        vaultDir: vault,
        masterKeyBytes: key,
      );
      expect(
        VaultCryptoService.decryptBytes(
          envelope: await encrypted.readAsBytes(),
          masterKeyBytes: key,
        ),
        orderedEquals(bytes),
      );

      final legacy = VaultCryptoService.encryptBytes(
        plaintext: bytes,
        masterKeyBytes: key,
      );
      await encrypted.writeAsBytes(legacy);
      await VaultCryptoService.decryptToFile(
        file: encrypted,
        destination: output,
        masterKeyBytes: key,
      );
      expect(await output.readAsBytes(), orderedEquals(bytes));
      await output.delete();

      legacy.last ^= 1;
      await encrypted.writeAsBytes(legacy);
      await expectLater(
        VaultCryptoService.decryptToFile(
          file: encrypted,
          destination: output,
          masterKeyBytes: key,
        ),
        throwsA(isA<Exception>()),
      );
      expect(await output.exists(), isFalse);

      final oversized = await source.open(mode: FileMode.write);
      await oversized.truncate(VaultCryptoService.maxImportBytes + 1);
      await oversized.close();
      await expectLater(
        VaultCryptoService.writeEncryptedFile(
          sourceFile: source,
          vaultDir: vault,
          masterKeyBytes: key,
        ),
        throwsA(isA<VaultFileTooLarge>()),
      );
    },
  );
}
