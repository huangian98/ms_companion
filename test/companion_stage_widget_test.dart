import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/core/theme/app_theme.dart';
import 'package:ms_companion/features/companion/companion_logic.dart';
import 'package:ms_companion/features/companion/companion_screen.dart';
import 'package:ms_companion/features/companion/interactive_pet_stage.dart';
import 'package:ms_companion/features/companion/pet_cartoon_painter.dart';
import 'package:ms_companion/features/dashboard/dashboard_screen.dart';
import 'package:ms_companion/features/heat/heat_banner.dart';
import 'package:ms_companion/features/heat/heat_service.dart';

class _StubRandom implements math.Random {
  _StubRandom(this.fixedDouble);

  double fixedDouble;

  @override
  bool nextBool() => fixedDouble < 0.5;

  @override
  double nextDouble() => fixedDouble;

  @override
  int nextInt(int max) => 0;
}

void main() {
  testWidgets('InteractivePetStage renders all species, responds to tap, and disposes cleanly',
      (tester) async {
    var petCount = 0;

    for (final species in CompanionSpecies.values) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: InteractivePetStage(
                species: species,
                colorTheme: PetColorTheme.values[
                    species.index % PetColorTheme.values.length],
                hat: PetHat.values[species.index % PetHat.values.length],
                glasses:
                    PetGlasses.values[species.index % PetGlasses.values.length],
                neckAccessory: PetNeckAccessory.values[
                    species.index % PetNeckAccessory.values.length],
                backdrop: PetBackdrop.values[
                    species.index % PetBackdrop.values.length],
                petName: 'Mochi',
                happiness: 80,
                treats: 3,
                flareMode: species == CompanionSpecies.cat,
                onPet: () => petCount++,
                onFeed: () {},
                onRest: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      final paintFinder = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is PetCartoonPainter,
      );
      final painter = tester.widget<CustomPaint>(paintFinder).painter!
          as PetCartoonPainter;
      final idleBefore = painter.idleT;
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.widget<CustomPaint>(paintFinder).painter, same(painter));
      expect(painter.idleT, isNot(idleBefore));
      expect(find.text('Tap or stroke Mochi to pet'), findsOneWidget);
      expect(find.text('3 Treat(s)'), findsOneWidget);
      expect(find.textContaining('Mochi: "'), findsOneWidget);
    }

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump(const Duration(milliseconds: 100));
    expect(petCount, 1);
    expect(find.text('So cozy! +5 XP'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('You got this!'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('Today and Companion screens render on 390x844 without overflow',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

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

    try {
      // 1. Today tab (DashboardScreen + PacingCard)
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const DashboardScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Daily Pacing & Hydration'), findsOneWidget);
      expect(find.textContaining('Stamina Task Planner'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // 1b. Today tab in Low-Spoon Mode (with high-contrast larger text theme)
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: MaterialApp(
            theme: AppTheme.lowSpoonHighContrast(),
            home: const DashboardScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.byTooltip('Low-Spoon / Flare Mode'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.textContaining('Stamina Task Planner'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Interactive Health & Cognitive Trends'),
        200,
      );
      expect(find.text('Interactive Health & Cognitive Trends'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Flare / Relapse Log'), 200);
      expect(find.text('Flare / Relapse Log'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // 2. Companion tab: sticky stage while scrolling, Cozy Sleep limits, & Customize
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const CompanionScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Pet XP today: 0 / 25'), findsOneWidget);
      expect(find.text('Cozy Sleep (2/2)'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final stickyHeader = find.byKey(const ValueKey('companion-sticky-pet-header'));
      expect(stickyHeader, findsOneWidget);
      expect(
        find.descendant(
          of: stickyHeader,
          matching: find.textContaining('Treat(s)'),
        ),
        findsNothing,
      );
      expect(find.text('Feed Treat (3)'), findsOneWidget);
      final initialHeaderTop = tester.getTopLeft(stickyHeader).dy;

      await tester.scrollUntilVisible(find.text('Daily Treat Missions'), 150);
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Daily Treat Missions'), findsOneWidget);
      expect(tester.getTopLeft(stickyHeader).dy, initialHeaderTop);
      expect(find.text('Weekly rerolls left: 5 / 5'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final rerollFinder = find.byTooltip('Reroll mission (5 left this week)');
      await tester.scrollUntilVisible(rerollFinder.first, 100);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(rerollFinder.first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Weekly rerolls left: 4 / 5'), findsOneWidget);

      final completeFinder = find.byTooltip('Complete & claim treat');
      await tester.tap(completeFinder.first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('1 / 3'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.scrollUntilVisible(find.text('Side Quests'), 150);
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Side Quests'), findsOneWidget);
      expect(find.text('0/30 XP • 0/3 treats'), findsOneWidget);
      await tester.tap(find.text('Sip Cool Water (+10 XP)'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('10/30 XP • 1/3 treats'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Cozy Sleep (2/2)'), -150);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Cozy Sleep (2/2)'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      final updatedPet = await db.getCompanionProfile();
      expect(updatedPet.xp, greaterThanOrEqualTo(15));
      expect(find.textContaining('Sleeping ('), findsOneWidget);
      expect(find.text('Cozy Sleep (15m)'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.scrollUntilVisible(find.text('Customize'), -150);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Customize'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Customize Companion'), findsOneWidget);
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await db.close();
    }
  });

  testWidgets('InteractivePetStage updates dialogue on 35% threshold roll only',
      (tester) async {
    final rng = _StubRandom(0.8);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: InteractivePetStage(
            species: CompanionSpecies.fox,
            petName: 'Mochi',
            happiness: 80,
            treats: 3,
            flareMode: false,
            random: rng,
            onPet: () {},
            onFeed: () {},
            onRest: () {},
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    final initialText = tester
        .widget<Text>(find.textContaining('Mochi: "'))
        .data!;

    // Roll >= 0.35 keeps existing message.
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      tester.widget<Text>(find.textContaining('Mochi: "')).data,
      initialText,
    );

    // Roll < 0.35 switches to next message.
    rng.fixedDouble = 0.2;
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      tester.widget<Text>(find.textContaining('Mochi: "')).data,
      isNot(initialText),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });

  test('PetCartoonPainter.shouldRepaint skips identical static frames', () {
    PetCartoonPainter buildPainter({
      double idleT = 0.25,
      PetReaction reaction = PetReaction.idle,
      PetIdleAction idleAction = PetIdleAction.none,
      double idleActionT = 0.0,
      bool isNapping = false,
      List<PetParticle> particles = const [],
    }) {
      return PetCartoonPainter(
        species: CompanionSpecies.fox,
        colorTheme: PetColorTheme.classic,
        hat: PetHat.none,
        glasses: PetGlasses.none,
        neckAccessory: PetNeckAccessory.none,
        backdrop: PetBackdrop.meadow,
        idleT: idleT,
        actionT: 0.0,
        idleAction: idleAction,
        idleActionT: idleActionT,
        isNapping: isNapping,
        reaction: reaction,
        isTreatHovering: false,
        flareMode: false,
        happiness: 80,
        lookOffset: Offset.zero,
        tiltY: 0.0,
        particles: particles,
      );
    }

    final base = buildPainter();
    expect(base.shouldRepaint(buildPainter()), isFalse);
    expect(base.shouldRepaint(buildPainter(idleT: 0.5)), isTrue);
    expect(
      base.shouldRepaint(buildPainter(idleAction: PetIdleAction.headTilt)),
      isTrue,
    );
    expect(base.shouldRepaint(buildPainter(idleActionT: 0.4)), isTrue);
    expect(base.shouldRepaint(buildPainter(isNapping: true)), isTrue);
    expect(
      base.shouldRepaint(buildPainter(reaction: PetReaction.petting)),
      isTrue,
    );
    expect(
      base.shouldRepaint(
        buildPainter(
          particles: [
            PetParticle(
              x: 10,
              y: 10,
              vx: 0,
              vy: -1,
              life: 1,
              kind: ParticleKind.heart,
              color: Colors.pink,
              size: 12,
            ),
          ],
        ),
      ),
      isTrue,
    );
  });

  test('PetIdlePose computes secondary motion & respects gentle modes', () {
    final lookPose = PetIdlePose.compute(
      action: PetIdleAction.lookAround,
      t: 0.25,
      idleT: 0.25,
      isNapping: false,
      flareMode: false,
    );
    expect(lookPose.lookOffset.dx.abs(), greaterThan(1.0));

    final earPose = PetIdlePose.compute(
      action: PetIdleAction.earTwitch,
      t: 0.125,
      idleT: 0.1,
      isNapping: false,
      flareMode: false,
    );
    expect(earPose.earWiggle.abs(), greaterThan(0.05));

    final tiltPose = PetIdlePose.compute(
      action: PetIdleAction.headTilt,
      t: 0.5,
      idleT: 0.0,
      isNapping: false,
      flareMode: false,
    );
    expect(tiltPose.headRoll, greaterThan(0.1));

    final hopPose = PetIdlePose.compute(
      action: PetIdleAction.happyHop,
      t: 0.5,
      idleT: 0.0,
      isNapping: false,
      flareMode: false,
    );
    expect(hopPose.hopY, lessThan(-5.0));
    expect(hopPose.happyEyes, isTrue);

    final napHopPose = PetIdlePose.compute(
      action: PetIdleAction.happyHop,
      t: 0.5,
      idleT: 0.0,
      isNapping: true,
      flareMode: false,
    );
    expect(napHopPose.hopY, 0.0);
    expect(napHopPose.closedEyes, isTrue);
    expect(napHopPose.happyEyes, isFalse);

    final wavePose = PetIdlePose.compute(
      action: PetIdleAction.pawWave,
      t: 0.5,
      idleT: 0.0,
      isNapping: false,
      flareMode: false,
    );
    expect(wavePose.pawWaveLift, greaterThan(10.0));

    final yawnPose = PetIdlePose.compute(
      action: PetIdleAction.cozyYawn,
      t: 0.5,
      idleT: 0.0,
      isNapping: false,
      flareMode: true,
    );
    expect(yawnPose.yawnAmount, closeTo(1.0, 0.01));
    expect(yawnPose.closedEyes, isTrue);

    final rng = math.Random(42);
    var prev = PetIdleAction.none;
    for (var i = 0; i < 40; i++) {
      final calmPick = PetIdlePose.pickNextAction(
        rng: rng,
        previous: prev,
        isNapping: false,
        flareMode: true,
        lowSpoon: false,
        lowSleepOrMorning: false,
      );
      expect(calmPick, isNot(PetIdleAction.happyHop));
      expect(calmPick, isNot(prev));
      prev = calmPick;

      final napPick = PetIdlePose.pickNextAction(
        rng: rng,
        previous: calmPick,
        isNapping: true,
        flareMode: false,
        lowSpoon: false,
        lowSleepOrMorning: false,
      );
      expect(
        napPick,
        anyOf(PetIdleAction.cozyYawn, PetIdleAction.earTwitch),
      );
    }
  });

  testWidgets('InteractivePetStage runs autonomous idle loops & disposes cleanly',
      (tester) async {
    for (final canFeed in [true, false]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InteractivePetStage(
              species: CompanionSpecies.fox,
              hat: PetHat.beanie,
              neckAccessory: PetNeckAccessory.scarf,
              petName: 'Mochi',
              happiness: 88,
              treats: 3,
              flareMode: false,
              canFeed: canFeed,
              feedCooldownMinutes: canFeed ? 0 : 12,
              random: math.Random(7),
              onPet: () {},
              onFeed: () {},
              onRest: () {},
            ),
          ),
        ),
      );

      // Advance past multiple autonomous idle intervals & transitions cleanly.
      for (var i = 0; i < 16; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(tester.takeException(), isNull);
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
