import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('upgrading v14 merges duplicate daily pacing rows', () async {
    final folder = await Directory.systemTemp.createTemp();
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/pacing.sqlite');
    final initial = AppDatabase(NativeDatabase(file));
    await initial.ensureDefaults();
    await initial.close();
    final old = sqlite3.open(file.path);
    final day = DateTime(2026, 12, 6);
    try {
      old.execute('PRAGMA user_version = 14');
      old.execute("""
        DROP INDEX idx_pacing_logs_date;
        CREATE INDEX idx_pacing_logs_date ON pacing_logs (date);
      """);
      final seconds = day.millisecondsSinceEpoch ~/ 1000;
      old.execute('INSERT INTO pacing_logs VALUES (1, ?, 2, 250)', [seconds]);
      old.execute('INSERT INTO pacing_logs VALUES (2, ?, 1, 500)', [seconds]);
    } finally {
      old.dispose();
    }
    final upgraded = AppDatabase(NativeDatabase(file));
    addTearDown(upgraded.close);
    await upgraded.getOrCreateTodayPacing(day);
    final result = await upgraded.watchTodayPacing(day).first;
    expect(result?.id, 1);
    expect(result?.spoonsUsed, 2);
    expect(result?.hydrationMl, 500);
  });
}
