import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/app.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/layout/foldable_layout.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/features/companion/companion_screen.dart';
import 'package:ms_companion/features/dashboard/dashboard_screen.dart';
import 'package:ms_companion/features/heat/heat_banner.dart';
import 'package:ms_companion/features/heat/heat_service.dart';

void main() {
  group('FoldableLayoutInfo', () {
    testWidgets('detects compact, unfolded dual-pane, book hinge, and tabletop postures',
        (tester) async {
      FoldableLayoutInfo? captured;

      Future<void> pumpProbe(
        Size size, {
        List<DisplayFeature> features = const [],
      }) async {
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(size: size, displayFeatures: features),
            child: Builder(
              builder: (ctx) {
                captured = FoldableLayoutInfo.of(ctx);
                return const SizedBox.shrink();
              },
            ),
          ),
        );
      }

      // Cover screen / phone portrait.
      await pumpProbe(const Size(390, 844));
      expect(captured!.windowClass, WindowSizeClass.compact);
      expect(captured!.useNavigationRail, isFalse);
      expect(captured!.isDualPane, isFalse);
      expect(captured!.isTabletop, isFalse);

      // Medium unfolded foldable.
      await pumpProbe(const Size(720, 844));
      expect(captured!.windowClass, WindowSizeClass.medium);
      expect(captured!.useNavigationRail, isTrue);
      expect(captured!.extendNavigationRail, isFalse);
      expect(captured!.isDualPane, isTrue);

      // Wide unfolded + vertical hinge (book posture).
      await pumpProbe(
        const Size(960, 840),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(468, 0, 24, 840),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureHalfOpened,
          ),
        ],
      );
      expect(captured!.windowClass, WindowSizeClass.expanded);
      expect(captured!.extendNavigationRail, isTrue);
      expect(captured!.verticalHinge, const Rect.fromLTWH(468, 0, 24, 840));
      expect(captured!.horizontalHinge, isNull);
      expect(captured!.isTabletop, isFalse);

      // Horizontal half-opened hinge (tabletop posture).
      await pumpProbe(
        const Size(800, 800),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(0, 388, 800, 24),
            type: DisplayFeatureType.fold,
            state: DisplayFeatureState.postureHalfOpened,
          ),
        ],
      );
      expect(captured!.isTabletop, isTrue);
      expect(captured!.horizontalHinge, const Rect.fromLTWH(0, 388, 800, 24));
    });
  });

  group('Foldable adaptive screens', () {
    testWidgets(
        'switches NavigationBar -> NavigationRail on unfold, respects hinges, and avoids overflow',
        (tester) async {
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      final overrides = [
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
      ];

      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetDisplayFeatures();
      });

      try {
        // 1. Compact folded cover screen -> bottom NavigationBar.
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        tester.view.displayFeatures.clear();

        await tester.pumpWidget(
          ProviderScope(
            overrides: overrides,
            child: const MsCompanionApp(),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.byType(NavigationBar), findsOneWidget);
        expect(find.byType(NavigationRail), findsNothing);
        expect(tester.takeException(), isNull);

        // 2. Unfold live -> NavigationRail + dual-pane Today screen.
        tester.view.physicalSize = const Size(840, 900);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.byType(NavigationRail), findsOneWidget);
        expect(find.byType(NavigationBar), findsNothing);
        expect(find.text('Daily Pacing & Hydration'), findsOneWidget);
        expect(find.text('Interactive Health & Cognitive Trends'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 3. Book posture with vertical physical hinge separating panes.
        tester.view.physicalSize = const Size(840, 800);
        tester.view.displayFeatures.clear();
        tester.view.displayFeatures.add(
          const DisplayFeature(
            bounds: Rect.fromLTWH(408, 0, 24, 800),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureHalfOpened,
          ),
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: overrides,
            child: const MaterialApp(home: DashboardScreen()),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(
          find.byKey(const ValueKey('foldable-vertical-hinge-spacer')),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);

        // 4. Tabletop posture on CompanionScreen splits pet above & missions below hinge.
        tester.view.physicalSize = const Size(800, 820);
        tester.view.displayFeatures.clear();
        tester.view.displayFeatures.add(
          const DisplayFeature(
            bounds: Rect.fromLTWH(0, 420, 800, 20),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureHalfOpened,
          ),
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: overrides,
            child: const MaterialApp(home: CompanionScreen()),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(
          find.byKey(const ValueKey('foldable-horizontal-hinge-spacer')),
          findsOneWidget,
        );
        expect(find.text('Daily Treat Missions'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 5. Fold back to compact cover screen cleanly.
        tester.view.physicalSize = const Size(390, 844);
        tester.view.displayFeatures.clear();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(db.close);
      }
    });
  });
}
