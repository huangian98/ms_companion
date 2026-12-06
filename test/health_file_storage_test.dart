import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/security/health_file_storage.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  late Directory cache;
  late HealthFileStorage storage;

  Future<File> createFile(String relativePath) async {
    final file = File('${cache.path}/$relativePath');
    await file.parent.create(recursive: true);
    return file.writeAsString('synthetic file');
  }

  setUp(() async {
    cache = await Directory.systemTemp.createTemp('health-storage-test-');
    storage = HealthFileStorage(cache: cache, android: true);
  });

  tearDown(() => cache.delete(recursive: true));

  test('only removes the app-owned copy of a selected document', () async {
    final original = await createFile('original.pdf');
    final copy = await createFile('file_picker/123/original.pdf');
    final link = Link('${copy.parent.path}/other.pdf');
    await link.create(original.path);

    await storage.removePickerCopy(original);
    await storage.removePickerCopy(File(link.path));
    await storage.removePickerCopy(copy);

    expect(await original.exists(), isTrue);
    expect(await link.exists(), isTrue);
    expect(await copy.exists(), isFalse);
  });

  test(
    'startup removes previous shares and orphaned Android picker copies',
    () async {
      final files = await Future.wait([
        createFile('ms_companion_health_shares/share-123/file.pdf'),
        createFile('share_plus/shared.csv'),
        createFile('file_picker/123/orphan.pdf'),
        createFile('ms_neurologist_visit_prep.pdf'),
        createFile('1734500000000_vault-copy.jpg'),
      ]);
      final unrelated = await createFile('other.pdf');

      await storage.cleanupAfterRestart();

      for (final file in files) {
        expect(await file.exists(), isFalse);
      }
      expect(await unrelated.exists(), isTrue);
    },
  );

  test('iOS removes returned copies and recognizes old Vault names', () async {
    final temporary = Directory('${cache.path}/picker-tmp');
    final picked = await createFile('picker-tmp/current.pdf');
    final old = await createFile('picker-tmp/vault.pdf');
    final unrelated = await createFile('picker-tmp/other.pdf');
    final storage = HealthFileStorage(
      cache: cache,
      android: false,
      iosPickerTemp: temporary,
    );

    await storage.removePickerCopy(picked);
    await storage.cleanupKnownIosPickerCopies(['vault.pdf', '../other.pdf']);

    expect(await picked.exists(), isFalse);
    expect(await old.exists(), isFalse);
    expect(await unrelated.exists(), isTrue);
  });

  test(
    'dismissal removes the staged share and the Android handoff copy',
    () async {
      late File staged;
      late File androidCopy;
      await storage.share(
        filename: 'report.pdf',
        prepare: (file) => file.writeAsString('synthetic report'),
        deliver: (file) async {
          staged = file;
          androidCopy = await createFile(
            'share_plus/${file.uri.pathSegments.last}',
          );
          return const ShareResult('', ShareResultStatus.dismissed);
        },
      );
      expect(await staged.exists(), isFalse);
      expect(await androidCopy.exists(), isFalse);
    },
  );

  test(
    'failed export removes partial output without opening the share sheet',
    () async {
      late File staged;
      await expectLater(
        storage.share(
          filename: 'report.pdf',
          prepare: (file) async {
            staged = file;
            await file.writeAsString('partial');
            throw const FileSystemException('synthetic write failure');
          },
          deliver: (_) async => fail('A failed export cannot be shared.'),
        ),
        throwsA(isA<FileSystemException>()),
      );
      expect(await staged.exists(), isFalse);
    },
  );
}
