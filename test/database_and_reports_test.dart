import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/reports/report_service.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.inMemory();
    await db.ensureDefaults();
  });

  tearDown(() async {
    await db.close();
  });

  test('stores profile, meds, check-ins and builds valid PDF & CSV', () async {
    await db.updateProfile(
      const HealthProfilesCompanion(
        fullName: Value('Alex'),
        msType: Value('RRMS'),
      ),
    );
    await db.addMedication(
      MedicationsCompanion.insert(
        name: 'Kesimpta',
        category: 'injection',
        dosage: '20mg',
        scheduleType: 'monthly',
      ),
    );
    await db.addSymptomCheckIn(
      SymptomCheckInsCompanion.insert(
        date: DateTime(2026, 12, 1),
        fatigue: const Value(3),
        brainFog: const Value(2),
      ),
    );
    await db.addFlareLog(
      FlareLogsCompanion.insert(
        startDate: DateTime(2026, 11, 20),
        symptoms: 'Right hand tingling',
      ),
    );

    final profile = await db.getProfile();
    final meds = await db.getAllMedications();
    final checkIns = await db.watchRecentCheckIns().first;
    final flares = await db.watchFlareLogs().first;

    final pdfBytes = await ReportService.buildNeurologistVisitPdf(
      profile: profile,
      medications: meds,
      medLogs: [],
      checkIns: checkIns,
      flares: flares,
    );
    expect(utf8.decode(pdfBytes.take(4).toList()), '%PDF');

    final csv = ReportService.buildCheckInsCsv(checkIns);
    expect(csv, contains('Fatigue'));
    expect(csv, contains('3'));

    await db.deleteSymptomCheckIn(checkIns.first.id);
    await db.deleteFlareLog(flares.first.id);
    expect(await db.watchRecentCheckIns().first, isEmpty);
    expect(await db.watchFlareLogs().first, isEmpty);
  });
}
