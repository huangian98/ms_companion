import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Manages the database encryption key, PBKDF2 PIN hash, and biometric auth.
class SecurityService {
  SecurityService({
    FlutterSecureStorage? storage,
    LocalAuthentication? localAuth,
  })  : _storage = storage ?? const FlutterSecureStorage(),
        _localAuth = localAuth ?? LocalAuthentication();

  static const _dbKeyStorageKey = 'ms_companion_db_key_v1';
  static const _pinHashStorageKey = 'ms_companion_pin_hash_v1';
  static const _lockEnabledKey = 'ms_companion_lock_enabled_v1';
  static const int _pbkdf2Iterations = 100000;

  final FlutterSecureStorage _storage;
  final LocalAuthentication _localAuth;

  /// Reads from Keychain/Keystore; in debug builds only, falls back to an
  /// app-private support file when running unsigned on iOS Simulator (-34018).
  Future<String?> _readSecret(String key) async {
    try {
      return await _storage.read(key: key);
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

  /// Returns the existing 32-byte hex DB key or generates and persists a new one.
  Future<String> getOrCreateDatabaseKey() async {
    final existing = await _readSecret(_dbKeyStorageKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final rng = Random.secure();
    final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
    final key = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    await _writeSecret(_dbKeyStorageKey, key);
    return key;
  }

  Future<bool> isLockEnabled() async {
    final val = await _readSecret(_lockEnabledKey);
    return val == 'true';
  }

  Future<void> setLockEnabled(bool enabled) async {
    await _writeSecret(_lockEnabledKey, enabled.toString());
  }

  Future<void> setPin(String pin) async {
    final encoded = hashPinWithPbkdf2(pin);
    await _writeSecret(_pinHashStorageKey, encoded);
    await setLockEnabled(true);
  }

  Future<bool> verifyPin(String pin) async {
    final stored = await _readSecret(_pinHashStorageKey);
    if (stored == null) return false;
    final ok = verifyPinHash(pin, stored);
    // Transparently upgrade any legacy static-salt hash on successful login.
    if (ok && !stored.startsWith('pbkdf2:')) {
      await _writeSecret(_pinHashStorageKey, hashPinWithPbkdf2(pin));
    }
    return ok;
  }

  Future<void> clearPin() async {
    await _deleteSecret(_pinHashStorageKey);
    await setLockEnabled(false);
  }

  Future<bool> canUseBiometrics() async {
    try {
      final canCheck = await _localAuth.canCheckBiometrics;
      final isSupported = await _localAuth.isDeviceSupported();
      return canCheck || isSupported;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticateBiometric() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Unlock your private MS health records',
        biometricOnly: false,
      );
    } catch (_) {
      return false;
    }
  }

  /// Generates a salted PBKDF2-HMAC-SHA256 hash (`pbkdf2:<saltHex>:<dkHex>`).
  static String hashPinWithPbkdf2(String pin, {List<int>? saltBytes}) {
    final salt = saltBytes ??
        List<int>.generate(16, (_) => Random.secure().nextInt(256));
    final derived = _pbkdf2HmacSha256(
      password: utf8.encode(pin),
      salt: salt,
      iterations: _pbkdf2Iterations,
      keyLength: 32,
    );
    return 'pbkdf2:${_toHex(salt)}:${_toHex(derived)}';
  }

  /// Verifies a PIN against either a PBKDF2 string or a legacy SHA-256 hex hash.
  static bool verifyPinHash(String pin, String stored) {
    if (stored.startsWith('pbkdf2:')) {
      final parts = stored.split(':');
      if (parts.length != 3) return false;
      final salt = _fromHex(parts[1]);
      final expected = _fromHex(parts[2]);
      if (salt == null || expected == null) return false;
      final actual = _pbkdf2HmacSha256(
        password: utf8.encode(pin),
        salt: salt,
        iterations: _pbkdf2Iterations,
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

      var u = Uint8List.fromList(hmac.convert(blockInput).bytes);
      final t = Uint8List.fromList(u);
      for (var i = 1; i < iterations; i++) {
        u = Uint8List.fromList(hmac.convert(u).bytes);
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
