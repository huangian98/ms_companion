import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/app.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/features/heat/heat_banner.dart';
import 'package:ms_companion/features/heat/heat_service.dart';

void main() {
  testWidgets('local day refreshes at midnight and after a missed refresh', (
    tester,
  ) async {
    var now = DateTime(2026, 12, 6, 23, 59, 59);
    final container = ProviderContainer(
      overrides: [
        localDayProvider.overrideWith(() => LocalDayNotifier(now: () => now)),
      ],
    );
    try {
      expect(container.read(localDayProvider), DateTime(2026, 12, 6));
      now = DateTime(2026, 12, 7);
      await tester.pump(const Duration(seconds: 1));
      expect(container.read(localDayProvider), DateTime(2026, 12, 7));

      now = DateTime(2026, 12, 9, 10);
      container.read(localDayProvider.notifier).refresh();
      expect(container.read(localDayProvider), DateTime(2026, 12, 9));
    } finally {
      container.dispose();
    }
  });

  testWidgets('App renders Dashboard and toggles Low-Spoon Mode',
      (tester) async {
    final db = AppDatabase.inMemory();
    await db.ensureDefaults();
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          currentHeatProvider.overrideWith(
            (ref) async => const HeatWeatherSnapshot(
              tempC: 22.0,
              apparentTempC: 22.0,
              humidityPercent: 45,
              maxForecastTempC: 24.0,
              isWarning: false,
              reason: 'Conditions are within your comfortable range.',
            ),
          ),
        ],
        child: const MsCompanionApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('MS Companion'), findsOneWidget);
    expect(find.text('Heat Risk Low: 22.0°C'), findsOneWidget);
    expect(find.text('Companion'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('1-Tap Symptom & Wellbeing Check-In'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('1-Tap Symptom & Wellbeing Check-In'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Interactive Health & Cognitive Trends'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Interactive Health & Cognitive Trends'), findsOneWidget);

    await tester.tap(find.byTooltip('Low-Spoon / Flare Mode'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byTooltip('Exit Low-Spoon Mode'), findsOneWidget);
    expect(find.byIcon(Icons.visibility), findsOneWidget);

    // Low-Spoon Mode keeps all Today tab items accessible.
    expect(find.text('Interactive Health & Cognitive Trends'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Stamina Task Planner'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Stamina Task Planner'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Fatigue Impact Check (MFIS-5)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Fatigue Impact Check (MFIS-5)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Flare / Relapse Log'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Flare / Relapse Log'), findsOneWidget);

    // Unmount widget tree and flush Drift's zero-duration stream cleanup timer.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await db.close();
  });
}
