import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Manages the database & vault encryption keys, PBKDF2 PIN hashing, lockout, and biometric auth.
class SecurityService {
  SecurityService({
    FlutterSecureStorage? storage,
    LocalAuthentication? localAuth,
  })  : _storage = storage ?? _defaultStorage,
        _localAuth = localAuth ?? LocalAuthentication();

  static const _defaultStorage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
      synchronizable: false,
    ),
    aOptions: AndroidOptions(
      resetOnError: false,
      migrateOnAlgorithmChange: true,
      migrateWithBackup: false,
      keyCipherAlgorithm:
          KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
      storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
    ),
  );

  static const _dbKeyStorageKey = 'ms_companion_db_key_v1';
  static const _pendingDbKeyStorageKey = 'ms_companion_db_pending_key_v1';
  static const _vaultKeyStorageKey = 'ms_companion_vault_key_v1';
  static const _pinHashStorageKey = 'ms_companion_pin_hash_v1';
  static const _lockEnabledKey = 'ms_companion_lock_enabled_v1';
  static const _pinFailCountKey = 'ms_companion_pin_fail_count_v1';
  static const _pinLockedUntilKey = 'ms_companion_pin_locked_until_v1';
  static const int _pbkdf2Iterations = 210000;
  static const int _legacyPbkdf2Iterations = 100000;
  static final RegExp _hexKeyPattern = RegExp(r'^[0-9a-fA-F]{64}$');

  final FlutterSecureStorage _storage;
  final LocalAuthentication _localAuth;

  /// Reads from device-only Keychain/Keystore (migrating legacy iOS items if needed);
  /// in debug builds only, falls back to an app-private file on unsigned simulator (-34018).
  Future<String?> _readSecret(String key) async {
    try {
      var val = await _storage.read(key: key);
      if ((val == null || val.isEmpty) && Platform.isIOS) {
        final legacy = await _storage.read(
          key: key,
          iOptions: IOSOptions.defaultOptions,
        );
        if (legacy != null && legacy.isNotEmpty) {
          await _storage.write(key: key, value: legacy);
          val = legacy;
        }
      }
      return val;
    } on PlatformException {
      if (!kDebugMode) rethrow;
      return _readFallbackFile(key);
    }
  }

  Future<void> _writeSecret(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException {
      if (!kDebugMode) rethrow;
      await _writeFallbackFile(key, value);
    }
  }

  Future<void> _deleteSecret(String key) async {
    try {
      await _storage.delete(key: key);
    } on PlatformException {
      if (!kDebugMode) rethrow;
      final file = await _fallbackFile(key);
      if (await file.exists()) await file.delete();
    }
  }

  Future<File> _fallbackFile(String key) async {
    final dir = await getApplicationSupportDirectory();
    if (!await dir.exists()) await dir.create(recursive: true);
    return File(p.join(dir.path, '.$key'));
  }

  Future<String?> _readFallbackFile(String key) async {
    final file = await _fallbackFile(key);
    if (!await file.exists()) return null;
    return file.readAsString();
  }

  Future<void> _writeFallbackFile(String key, String value) async {
    final file = await _fallbackFile(key);
    await file.writeAsString(value, flush: true);
  }

  /// Validates a 256-bit hex-encoded key (64 hex chars).
  static bool isValidHexKey(String key) => _hexKeyPattern.hasMatch(key);

  /// Generates a fresh cryptographically random 256-bit hex key.
  static String generateHexKey() {
    final rng = Random.secure();
    final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
    return _toHex(bytes);
  }

  /// Recovers an interrupted rotation using the key accepted by SQLCipher.
  Future<T> openDatabase<T>({
    required Future<T> Function(String) open,
    required Future<bool> Function(String) acceptsKey,
  }) async {
    final current = await _readSecret(_dbKeyStorageKey);
    final pending = await _readSecret(_pendingDbKeyStorageKey);
    if (pending != null && isValidHexKey(pending)) {
      if (await acceptsKey(pending)) {
        await _commitDatabaseKey(pending);
        return open(pending);
      }
      if (current == null ||
          !isValidHexKey(current) ||
          !await acceptsKey(current)) {
        throw StateError('Could not recover the database encryption key.');
      }
      await _deleteSecret(_pendingDbKeyStorageKey);
      return open(current);
    }
    if (current != null && isValidHexKey(current)) return open(current);

    final key = generateHexKey();
    await _writeSecret(_dbKeyStorageKey, key);
    return open(key);
  }

  /// Keeps both keys available until the new key can reopen the database.
  Future<void> rotateDatabaseKey({
    required Future<void> Function(String) rekey,
    required Future<bool> Function(String) acceptsKey,
  }) async {
    final staged = await _readSecret(_pendingDbKeyStorageKey);
    final current = await _readSecret(_dbKeyStorageKey);
    if (staged != null && isValidHexKey(staged)) {
      if (await acceptsKey(staged)) {
        await _commitDatabaseKey(staged);
        return;
      }
      if (current == null ||
          !isValidHexKey(current) ||
          !await acceptsKey(current)) {
        throw StateError('Could not recover the database encryption key.');
      }
    }
    final next = generateHexKey();
    await _writeSecret(_pendingDbKeyStorageKey, next);
    await rekey(next);
    if (!await acceptsKey(next)) {
      throw StateError('The database could not be reopened with its new key.');
    }
    await _commitDatabaseKey(next);
  }

  Future<void> _commitDatabaseKey(String key) async {
    await _writeSecret(_dbKeyStorageKey, key);
    await _deleteSecret(_pendingDbKeyStorageKey);
  }

  /// Returns or creates the separate 256-bit key used for Health Vault file encryption.
  Future<String> getOrCreateVaultKey() async {
    final existing = await _readSecret(_vaultKeyStorageKey);
    if (existing != null && isValidHexKey(existing)) {
      return existing;
    }
    final key = generateHexKey();
    await _writeSecret(_vaultKeyStorageKey, key);
    return key;
  }

  /// Returns raw 32-byte Health Vault master key for HKDF per-file derivation.
  Future<Uint8List> getOrCreateVaultKeyBytes() async {
    final hexKey = await getOrCreateVaultKey();
    final bytes = _fromHex(hexKey);
    if (bytes == null || bytes.length != 32) {
      throw StateError('Stored vault key has invalid length.');
    }
    return Uint8List.fromList(bytes);
  }

  Future<bool> isLockEnabled() async {
    final val = await _readSecret(_lockEnabledKey);
    return val == 'true';
  }

  Future<void> setLockEnabled(bool enabled) async {
    await _writeSecret(_lockEnabledKey, enabled.toString());
  }

  Future<void> setPin(String pin) async {
    final encoded = await Isolate.run(() => hashPinWithPbkdf2(pin));
    await _writeSecret(_pinHashStorageKey, encoded);
    await resetPinLockout();
    await setLockEnabled(true);
  }

  Future<bool> verifyPin(String pin) async {
    final stored = await _readSecret(_pinHashStorageKey);
    if (stored == null) return false;
    final ok = await Isolate.run(() => verifyPinHash(pin, stored));
    if (ok) {
      await resetPinLockout();
      // Transparently upgrade any legacy v1/SHA-256 hash to 210k PBKDF2 v2.
      if (!stored.startsWith('pbkdf2_v2:')) {
        final upgraded = await Isolate.run(() => hashPinWithPbkdf2(pin));
        await _writeSecret(_pinHashStorageKey, upgraded);
      }
    }
    return ok;
  }

  static Duration computeLockoutDuration(int failedAttempts) {
    if (failedAttempts >= 10) return const Duration(minutes: 5);
    if (failedAttempts >= 8) return const Duration(minutes: 2);
    if (failedAttempts >= 5) return const Duration(seconds: 30);
    return Duration.zero;
  }

  Future<Duration> getPinLockoutRemaining({DateTime? now}) async {
    final raw = await _readSecret(_pinLockedUntilKey);
    if (raw == null) return Duration.zero;
    final untilMs = int.tryParse(raw);
    if (untilMs == null) return Duration.zero;
    final until = DateTime.fromMillisecondsSinceEpoch(untilMs);
    final current = now ?? DateTime.now();
    if (!current.isBefore(until)) return Duration.zero;
    return until.difference(current);
  }

  Future<Duration> recordFailedPinAttempt({DateTime? now}) async {
    final current = now ?? DateTime.now();
    final rawCount = await _readSecret(_pinFailCountKey);
    final nextCount = (int.tryParse(rawCount ?? '') ?? 0) + 1;
    await _writeSecret(_pinFailCountKey, nextCount.toString());
    final backoff = computeLockoutDuration(nextCount);
    if (backoff > Duration.zero) {
      final until = current.add(backoff);
      await _writeSecret(
        _pinLockedUntilKey,
        until.millisecondsSinceEpoch.toString(),
      );
    }
    return backoff;
  }

  Future<void> resetPinLockout() async {
    await _deleteSecret(_pinFailCountKey);
    await _deleteSecret(_pinLockedUntilKey);
  }

  /// Verifies [pin] while enforcing persistent exponential-style lockout.
  Future<({bool valid, Duration lockoutRemaining})> verifyPinWithLockout(
    String pin, {
    DateTime? now,
  }) async {
    final current = now ?? DateTime.now();
    final remaining = await getPinLockoutRemaining(now: current);
    if (remaining > Duration.zero) {
      return (valid: false, lockoutRemaining: remaining);
    }
    final valid = await verifyPin(pin);
    if (valid) {
      return (valid: true, lockoutRemaining: Duration.zero);
    }
    final appliedBackoff = await recordFailedPinAttempt(now: current);
    return (valid: false, lockoutRemaining: appliedBackoff);
  }

  Future<void> clearPin() async {
    await _deleteSecret(_pinHashStorageKey);
    await resetPinLockout();
    await setLockEnabled(false);
  }

  Future<bool> canUseBiometrics() async {
    try {
      final canCheck = await _localAuth.canCheckBiometrics;
      if (!canCheck) return false;
      final available = await _localAuth.getAvailableBiometrics();
      return available.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticateBiometric() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Unlock your private MS health records',
        biometricOnly: true,
      );
    } catch (_) {
      return false;
    }
  }

  /// Generates a salted PBKDF2-HMAC-SHA256 hash (`pbkdf2_v2:<iter>:<saltHex>:<dkHex>`).
  static String hashPinWithPbkdf2(String pin, {List<int>? saltBytes}) {
    final salt = saltBytes ??
        List<int>.generate(32, (_) => Random.secure().nextInt(256));
    final derived = _pbkdf2HmacSha256(
      password: utf8.encode(pin),
      salt: salt,
      iterations: _pbkdf2Iterations,
      keyLength: 32,
    );
    return 'pbkdf2_v2:$_pbkdf2Iterations:${_toHex(salt)}:${_toHex(derived)}';
  }

  /// Verifies a PIN against `pbkdf2_v2:`, legacy `pbkdf2:`, or legacy SHA-256 hex hashes.
  static bool verifyPinHash(String pin, String stored) {
    if (stored.startsWith('pbkdf2_v2:')) {
      final parts = stored.split(':');
      if (parts.length != 4) return false;
      final iterations = int.tryParse(parts[1]);
      final salt = _fromHex(parts[2]);
      final expected = _fromHex(parts[3]);
      if (iterations == null ||
          iterations < _legacyPbkdf2Iterations ||
          iterations > 2000000 ||
          salt == null ||
          expected == null) {
        return false;
      }
      final actual = _pbkdf2HmacSha256(
        password: utf8.encode(pin),
        salt: salt,
        iterations: iterations,
        keyLength: expected.length,
      );
      return _constantTimeEquals(actual, expected);
    }
    if (stored.startsWith('pbkdf2:')) {
      final parts = stored.split(':');
      if (parts.length != 3) return false;
      final salt = _fromHex(parts[1]);
      final expected = _fromHex(parts[2]);
      if (salt == null || expected == null) return false;
      final actual = _pbkdf2HmacSha256(
        password: utf8.encode(pin),
        salt: salt,
        iterations: _legacyPbkdf2Iterations,
        keyLength: expected.length,
      );
      return _constantTimeEquals(actual, expected);
    }
    final legacy = sha256.convert(utf8.encode('ms_companion_salt:$pin')).bytes;
    final storedBytes = _fromHex(stored);
    if (storedBytes == null) return false;
    return _constantTimeEquals(legacy, storedBytes);
  }

  static Uint8List _pbkdf2HmacSha256({
    required List<int> password,
    required List<int> salt,
    required int iterations,
    required int keyLength,
  }) {
    final hmac = Hmac(sha256, password);
    const hashLen = 32;
    final numBlocks = (keyLength + hashLen - 1) ~/ hashLen;
    final out = Uint8List(numBlocks * hashLen);

    for (var block = 1; block <= numBlocks; block++) {
      final blockInput = Uint8List(salt.length + 4)
        ..setRange(0, salt.length, salt)
        ..[salt.length] = (block >> 24) & 0xff
        ..[salt.length + 1] = (block >> 16) & 0xff
        ..[salt.length + 2] = (block >> 8) & 0xff
        ..[salt.length + 3] = block & 0xff;

      var u = hmac.convert(blockInput).bytes;
      final t = Uint8List.fromList(u);
      for (var i = 1; i < iterations; i++) {
        u = hmac.convert(u).bytes;
        for (var j = 0; j < hashLen; j++) {
          t[j] ^= u[j];
        }
      }
      out.setRange((block - 1) * hashLen, block * hashLen, t);
    }
    return Uint8List.sublistView(out, 0, keyLength);
  }

  static bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  static String _toHex(List<int> bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  static List<int>? _fromHex(String hex) {
    if (hex.length.isOdd) return null;
    final result = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      final byte = int.tryParse(hex.substring(i, i + 2), radix: 16);
      if (byte == null) return null;
      result.add(byte);
    }
    return result;
  }
}
