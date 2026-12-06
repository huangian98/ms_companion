import 'dart:async';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'vault_crypto_service.dart';

/// Owns cleanup for file-picker copies and user-initiated health exports.
class HealthFileStorage {
  HealthFileStorage({
    required Directory cache,
    required bool android,
    Directory? iosPickerTemp,
  }) : _cache = cache,
       _android = android,
       _iosPickerTemp = iosPickerTemp;

  static const _shareDirectory = 'ms_companion_health_shares';
  static const _legacyReportNames = {
    'ms_neurologist_visit_prep.pdf',
    'ms_symptom_history.csv',
  };
  static final _legacyVaultShare = RegExp(
    r'^\d{13}_[\w.\-]+\.(pdf|png|jpe?g)$',
    caseSensitive: false,
  );
  static const _androidHandoff = Duration(minutes: 2);

  final Directory _cache;
  final bool _android;
  final Directory? _iosPickerTemp;

  Directory get _pickerCache => Directory(p.join(_cache.path, 'file_picker'));
  Directory get _shareCache => Directory(p.join(_cache.path, _shareDirectory));
  Directory get _androidShareCache =>
      Directory(p.join(_cache.path, 'share_plus'));

  static Future<HealthFileStorage> open() async {
    final cache = await getTemporaryDirectory();
    Directory? iosPickerTemp;
    if (Platform.isIOS) {
      // file_picker uses NSTemporaryDirectory rather than the Library/Caches
      // directory returned by path_provider. Only trust temp in our sandbox.
      final temp = Directory.systemTemp;
      final cachePath = await cache.resolveSymbolicLinks();
      try {
        final tempPath = await temp.resolveSymbolicLinks();
        if (p.isWithin(p.dirname(p.dirname(cachePath)), tempPath)) {
          iosPickerTemp = temp;
        }
      } on FileSystemException {
        // The temporary directory may not exist yet.
      }
    }
    return HealthFileStorage(
      cache: cache,
      android: Platform.isAndroid,
      iosPickerTemp: iosPickerTemp,
    );
  }

  /// Removes a returned picker copy only if it resides in the plugin's
  /// app-owned cache. Original user-selected files are never removed.
  Future<void> removePickerCopy(File file) async {
    if (_android) {
      await _removeOwnedFile(file, _pickerCache);
    } else if (_iosPickerTemp case final temp?) {
      await _removeOwnedFile(file, temp, directChild: true);
    }
  }

  Future<void> cleanupAfterRestart() async {
    await _clearTree(_shareCache, scrub: true);
    if (_android) {
      // Both plugin directories are app-private. FilePicker is only used by
      // the Vault, and SharePlus only caches files for health exports here.
      await _clearTree(_pickerCache, scrub: false);
      await _clearTree(_androidShareCache, scrub: true);
    }
    try {
      await for (final item in _cache.list(followLinks: false)) {
        if (item is! File) continue;
        final name = p.basename(item.path);
        if (_legacyReportNames.contains(name) ||
            _legacyVaultShare.hasMatch(name)) {
          await _removeOwnedFile(item, _cache, directChild: true, scrub: true);
        }
      }
    } on FileSystemException {
      // Cache cleanup must not prevent the app opening.
    }
  }

  /// Removes identifiable imports left in the shared iOS temporary directory
  /// by earlier versions. A flat directory provides no reliable ownership
  /// marker for orphaned files whose names are no longer in the Vault.
  Future<void> cleanupKnownIosPickerCopies(
    Iterable<String> documentNames,
  ) async {
    final temp = _iosPickerTemp;
    if (temp == null) return;
    for (final name in documentNames) {
      if (p.basename(name) != name ||
          name.isEmpty ||
          name == '.' ||
          name == '..') {
        continue;
      }
      await _removeOwnedFile(
        File(p.join(temp.path, name)),
        temp,
        directChild: true,
      );
    }
  }

  Future<void> share({
    required String filename,
    required Future<void> Function(File) prepare,
    required Future<ShareResult> Function(File) deliver,
  }) async {
    final root = await _shareCache.create(recursive: true);
    final operation = await root.createTemp('share-');
    final safeName = p.basename(filename).replaceAll(RegExp(r'[^\w.\-]'), '_');
    // SharePlus copies by basename on Android. Unique names prevent the
    // cleanup of one share from removing the next share's copy.
    final name =
        '${p.basename(operation.path)}_${safeName.isEmpty ? 'document' : safeName}';
    final file = File(p.join(operation.path, name));
    final androidCopy = File(p.join(_androidShareCache.path, name));
    var handoff = false;
    try {
      await prepare(file);
      final result = await deliver(file);
      handoff = result.status != ShareResultStatus.dismissed;
    } finally {
      await _clearTree(operation, scrub: true);
      if (_android) {
        if (handoff) {
          // The chooser may return before the recipient has read its URI.
          Timer(_androidHandoff, () {
            unawaited(
              _removeOwnedFile(androidCopy, _androidShareCache, scrub: true),
            );
          });
        } else {
          await _removeOwnedFile(androidCopy, _androidShareCache, scrub: true);
        }
      }
    }
  }

  static Future<void> _removeOwnedFile(
    File file,
    Directory owner, {
    bool directChild = false,
    bool scrub = false,
  }) async {
    try {
      if (await FileSystemEntity.type(file.path, followLinks: false) !=
          FileSystemEntityType.file) {
        return;
      }
      if (await FileSystemEntity.type(owner.path, followLinks: false) !=
          FileSystemEntityType.directory) {
        return;
      }
      final filePath = await file.resolveSymbolicLinks();
      final rootPath = await owner.resolveSymbolicLinks();
      if (!p.isWithin(rootPath, filePath) ||
          (directChild && p.dirname(filePath) != rootPath)) {
        return;
      }
      if (scrub) {
        await VaultCryptoService.secureDeleteFile(File(filePath));
      } else {
        await File(filePath).delete();
      }
    } on FileSystemException {
      // The OS may already have reclaimed the cached file.
    }
  }

  static Future<void> _clearTree(Directory root, {required bool scrub}) async {
    try {
      if (await FileSystemEntity.type(root.path, followLinks: false) !=
          FileSystemEntityType.directory) {
        return;
      }
      await for (final item in root.list(followLinks: false)) {
        if (item is Directory) {
          await _clearTree(item, scrub: scrub);
        } else if (item is File) {
          await _removeOwnedFile(item, root, scrub: scrub);
        } else if (item is Link) {
          await item.delete();
        }
      }
      await root.delete();
    } on FileSystemException {
      // Retry any remaining files the next time the app starts.
    }
  }
}
