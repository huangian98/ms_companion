import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/features/exercise/exercise_catalog.dart';
import 'package:ms_companion/features/reports/report_service.dart';
import 'package:ms_companion/features/symptoms/circadian_fatigue_logic.dart';
import 'package:ms_companion/features/symptoms/mood_screener_logic.dart';
import 'package:ms_companion/features/symptoms/mood_screener_screen.dart';

void main() {
  group('MoodScreenerLogic', () {
    test('evaluates PHQ-2, GAD-2, PHQ-4 totals and elevated thresholds', () {
      final minimal = MoodScreenerLogic.evaluate([0, 1, 0, 1]);
      expect(minimal.phq2Score, 1);
      expect(minimal.gad2Score, 1);
      expect(minimal.totalScore, 2);
      expect(minimal.phq2Elevated, isFalse);
      expect(minimal.gad2Elevated, isFalse);
      expect(minimal.severityLabel, 'Minimal / Normal');

      final elevatedPhq = MoodScreenerLogic.evaluate([2, 1, 1, 1]);
      expect(elevatedPhq.phq2Score, 3);
      expect(elevatedPhq.gad2Score, 2);
      expect(elevatedPhq.totalScore, 5);
      expect(elevatedPhq.phq2Elevated, isTrue);
      expect(elevatedPhq.gad2Elevated, isFalse);
      expect(elevatedPhq.severityLabel, 'Mild');

      final severe = MoodScreenerLogic.evaluate([3, 2, 2, 3]);
      expect(severe.phq2Score, 5);
      expect(severe.gad2Score, 5);
      expect(severe.totalScore, 10);
      expect(severe.phq2Elevated, isTrue);
      expect(severe.gad2Elevated, isTrue);
      expect(severe.severityLabel, 'Elevated / Severe');
    });
  });

  group('CircadianFatigueLogic', () {
    test('detects afternoon dip across symptom check-in timestamps', () {
      final empty = CircadianFatigueLogic.summarize(const []);
      expect(empty.peakWindow, isNull);
      expect(empty.afternoonDipDetected, isFalse);

      final sampleCheckIns = [
        SymptomCheckIn(
          id: 1,
          date: DateTime(2026, 12, 4, 8, 30),
          fatigue: 2,
          brainFog: 1,
          spasticityPain: 1,
          mobility: 1,
          mood: 4,
          triggersJson: '[]',
          helpersJson: '[]',
          barriersJson: '[]',
          notes: '',
        ),
        SymptomCheckIn(
          id: 2,
          date: DateTime(2026, 12, 4, 14, 15),
          fatigue: 4,
          brainFog: 3,
          spasticityPain: 2,
          mobility: 2,
          mood: 3,
          triggersJson: '[]',
          helpersJson: '[]',
          barriersJson: '[]',
          notes: '',
        ),
        SymptomCheckIn(
          id: 3,
          date: DateTime(2026, 12, 4, 15, 45),
          fatigue: 5,
          brainFog: 4,
          spasticityPain: 3,
          mobility: 2,
          mood: 3,
          triggersJson: '[]',
          helpersJson: '[]',
          barriersJson: '[]',
          notes: '',
        ),
      ];

      final summary = CircadianFatigueLogic.summarize(sampleCheckIns);
      expect(summary.peakWindow, CircadianWindow.afternoon);
      expect(summary.afternoonDipDetected, isTrue);
      expect(summary.insight, contains('Afternoon Dip'));
    });
  });

  group('MBCT mindfulness routines & MoodScreener persistence/PDF', () {
    test('curated routines include zero-spoon audio-free MBCT routines', () {
      final mindful = ExerciseLogic.mindfulnessRoutines(curatedMsRoutines);
      expect(mindful.length, greaterThanOrEqualTo(2));
      for (final r in mindful) {
        expect(r.estimatedSpoons, 0);
        expect(r.isSeatedFriendly, isTrue);
        expect(r.isCoolingFriendly, isTrue);
      }
    });

    test('persists mood screenings and includes them in Visit Prep PDF',
        () async {
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();
      try {
        await db.addMoodScreening(
          MoodScreeningsCompanion.insert(
            completedAt: DateTime(2026, 12, 5, 9, 0),
            phq2Score: 3,
            gad2Score: 4,
            totalScore: 7,
          ),
        );
        final stored = await db.watchMoodScreenings().first;
        expect(stored, hasLength(1));
        expect(stored.first.totalScore, 7);

        final profile = await db.getProfile();
        final pdfBytes = await ReportService.buildNeurologistVisitPdf(
          profile: profile,
          medications: const [],
          medLogs: const [],
          checkIns: const [],
          flares: const [],
          moodScreenings: stored,
        );
        expect(pdfBytes.length, greaterThan(500));
        expect(String.fromCharCodes(pdfBytes.take(4)), '%PDF');
      } finally {
        await db.close();
      }
    });

    testWidgets('MoodScreenerScreen renders, computes elevated warning, and saves on 390x844',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [databaseProvider.overrideWithValue(db)],
            child: const MaterialApp(home: MoodScreenerScreen()),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text('Mood & Anxiety Check'), findsOneWidget);
        expect(find.text('Minimal / Normal'), findsOneWidget);

        // Select "3" on question 1 and question 3 -> PHQ-2 3, GAD-2 3 (Moderate).
        final threes = find.text('3');
        await tester.tap(threes.at(0));
        await tester.tap(threes.at(2));
        await tester.pump();

        expect(find.text('MS Helplines & Resources'), findsOneWidget);
        expect(find.text('Mindful Relief (MBCT)'), findsOneWidget);

        final saveBtn = find.text('Save Mood & Anxiety Check (+10 XP & +1 Treat)');
        await tester.ensureVisible(saveBtn);
        await tester.pump();
        await tester.tap(saveBtn);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        final rows = await tester.runAsync(
          () => db.watchMoodScreenings().first,
        );
        expect(rows, hasLength(1));
        expect(rows!.first.phq2Score, 3);
        expect(rows.first.gad2Score, 3);
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(db.close);
      }
    });
  });
}
