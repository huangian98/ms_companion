import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Manages the database encryption key, optional PIN hash, and biometric auth.
class SecurityService {
  SecurityService({
    FlutterSecureStorage? storage,
    LocalAuthentication? localAuth,
  })  : _storage = storage ?? const FlutterSecureStorage(),
        _localAuth = localAuth ?? LocalAuthentication();

  static const _dbKeyStorageKey = 'ms_companion_db_key_v1';
  static const _pinHashStorageKey = 'ms_companion_pin_hash_v1';
  static const _lockEnabledKey = 'ms_companion_lock_enabled_v1';

  final FlutterSecureStorage _storage;
  final LocalAuthentication _localAuth;

  /// Reads from Keychain/Keystore, falling back to app-private support file
  /// when running unsigned on iOS Simulator (errSecMissingEntitlement -34018).
  Future<String?> _readSecret(String key) async {
    try {
      return await _storage.read(key: key);
    } on PlatformException {
      return _readFallbackFile(key);
    }
  }

  Future<void> _writeSecret(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException {
      await _writeFallbackFile(key, value);
    }
  }

  Future<void> _deleteSecret(String key) async {
    try {
      await _storage.delete(key: key);
    } on PlatformException {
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

  Future<bool> hasPin() async {
    final hash = await _readSecret(_pinHashStorageKey);
    return hash != null && hash.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    final hash = _hashPin(pin);
    await _writeSecret(_pinHashStorageKey, hash);
    await setLockEnabled(true);
  }

  Future<bool> verifyPin(String pin) async {
    final stored = await _readSecret(_pinHashStorageKey);
    if (stored == null) return false;
    return stored == _hashPin(pin);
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

  String _hashPin(String pin) {
    final bytes = utf8.encode('ms_companion_salt:$pin');
    return sha256.convert(bytes).toString();
  }
}
