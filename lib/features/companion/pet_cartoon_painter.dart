import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'companion_logic.dart';

enum PetReaction { idle, petting, eating, resting }

enum PetIdleAction {
  none,
  lookAround,
  earTwitch,
  headTilt,
  happyHop,
  pawWave,
  cozyYawn,
}

/// Computed secondary-motion offsets for ambient & autonomous idle behaviors.
class PetIdlePose {
  const PetIdlePose({
    this.swayX = 0.0,
    this.hopY = 0.0,
    this.squashBoost = 0.0,
    this.headRoll = 0.0,
    this.earWiggle = 0.0,
    this.tailBoost = 0.0,
    this.lookOffset = Offset.zero,
    this.pawWaveLift = 0.0,
    this.pawWaveAngle = 0.0,
    this.yawnAmount = 0.0,
    this.closedEyes = false,
    this.happyEyes = false,
  });

  static const zero = PetIdlePose();

  final double swayX;
  final double hopY;
  final double squashBoost;
  final double headRoll;
  final double earWiggle;
  final double tailBoost;
  final Offset lookOffset;
  final double pawWaveLift;
  final double pawWaveAngle;
  final double yawnAmount;
  final bool closedEyes;
  final bool happyEyes;

  static Duration durationFor(PetIdleAction action) {
    return switch (action) {
      PetIdleAction.lookAround => const Duration(milliseconds: 2100),
      PetIdleAction.earTwitch => const Duration(milliseconds: 950),
      PetIdleAction.headTilt => const Duration(milliseconds: 1850),
      PetIdleAction.happyHop => const Duration(milliseconds: 1100),
      PetIdleAction.pawWave => const Duration(milliseconds: 1650),
      PetIdleAction.cozyYawn => const Duration(milliseconds: 2200),
      PetIdleAction.none => const Duration(milliseconds: 600),
    };
  }

  static PetIdleAction pickNextAction({
    required math.Random rng,
    required PetIdleAction previous,
    required bool isNapping,
    required bool flareMode,
    required bool lowSpoon,
    required bool lowSleepOrMorning,
  }) {
    final List<PetIdleAction> pool;
    if (isNapping) {
      pool = const [PetIdleAction.cozyYawn, PetIdleAction.earTwitch];
    } else if (flareMode || lowSpoon || lowSleepOrMorning) {
      pool = const [
        PetIdleAction.cozyYawn,
        PetIdleAction.headTilt,
        PetIdleAction.lookAround,
        PetIdleAction.earTwitch,
      ];
    } else {
      pool = const [
        PetIdleAction.lookAround,
        PetIdleAction.earTwitch,
        PetIdleAction.headTilt,
        PetIdleAction.pawWave,
        PetIdleAction.happyHop,
        PetIdleAction.cozyYawn,
      ];
    }

    final candidates = pool.length > 1
        ? pool.where((a) => a != previous).toList()
        : pool;
    return candidates[rng.nextInt(candidates.length)];
  }

  static PetIdlePose compute({
    required PetIdleAction action,
    required double t,
    required double idleT,
    required bool isNapping,
    required bool flareMode,
  }) {
    final clampedT = t.clamp(0.0, 1.0);
    final ambientPhase = idleT * math.pi * 2;
    final swayX = math.sin(ambientPhase) * (isNapping ? 0.9 : 2.0);
    var headRoll = math.sin(ambientPhase) * (isNapping ? 0.015 : 0.025);

    final env = math.sin(clampedT * math.pi);
    var hopY = 0.0;
    var squashBoost = 0.0;
    var earWiggle = 0.0;
    var tailBoost = 0.0;
    var lookOffset = Offset.zero;
    var pawWaveLift = 0.0;
    var pawWaveAngle = 0.0;
    var yawnAmount = 0.0;
    var closedEyes = false;
    var happyEyes = false;

    switch (action) {
      case PetIdleAction.none:
        break;
      case PetIdleAction.lookAround:
        final sweep = math.sin(clampedT * math.pi * 2) * env;
        lookOffset = Offset(sweep * 3.4, -0.5 * env);
        headRoll += sweep * 0.065;
      case PetIdleAction.earTwitch:
        final twitch = math.sin(clampedT * math.pi * 4) * env;
        earWiggle = twitch * 0.24;
        tailBoost = twitch * 0.35;
      case PetIdleAction.headTilt:
        headRoll += env * 0.165;
        lookOffset = Offset(1.8 * env, -0.8 * env);
        earWiggle = env * 0.08;
      case PetIdleAction.happyHop:
        if (!isNapping && !flareMode) {
          hopY = -env * 11.0;
          squashBoost = math.sin(clampedT * math.pi * 2) * 0.045;
          tailBoost = math.sin(clampedT * math.pi * 4) * 0.55;
          happyEyes = clampedT > 0.12 && clampedT < 0.88;
        }
      case PetIdleAction.pawWave:
        pawWaveLift = env * 19.0;
        pawWaveAngle = math.sin(clampedT * math.pi * 6) * env * 0.38;
        headRoll -= env * 0.06;
        tailBoost = env * 0.25;
      case PetIdleAction.cozyYawn:
        yawnAmount = env;
        squashBoost = -env * 0.035;
        headRoll -= env * 0.045;
        closedEyes = clampedT > 0.12 && clampedT < 0.88;
    }

    if (isNapping) {
      closedEyes = true;
      happyEyes = false;
      hopY = 0.0;
    }

    return PetIdlePose(
      swayX: swayX,
      hopY: hopY,
      squashBoost: squashBoost,
      headRoll: headRoll,
      earWiggle: earWiggle,
      tailBoost: tailBoost,
      lookOffset: lookOffset,
      pawWaveLift: pawWaveLift,
      pawWaveAngle: pawWaveAngle,
      yawnAmount: yawnAmount,
      closedEyes: closedEyes,
      happyEyes: happyEyes,
    );
  }
}

enum ParticleKind { heart, sparkle, crumb, zzz }

class PetParticle {
  PetParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.life,
    required this.kind,
    required this.color,
    required this.size,
  });

  double x;
  double y;
  double vx;
  double vy;
  double life; // 1.0 -> 0.0
  final ParticleKind kind;
  final Color color;
  final double size;
}

class PetPalette {
  const PetPalette({
    required this.highlight,
    required this.primary,
    required this.shadow,
    required this.accent,
    required this.earInner,
    required this.iris,
  });

  final Color highlight;
  final Color primary;
  final Color shadow;
  final Color accent;
  final Color earInner;
  final Color iris;
}

/// Returns the cel-shaded cartoon color palette for a given species & color theme.
PetPalette petPaletteFor(CompanionSpecies species, PetColorTheme theme) {
  if (theme == PetColorTheme.classic) {
    return switch (species) {
      CompanionSpecies.fox => const PetPalette(
          highlight: Color(0xFFFDBA74),
          primary: Color(0xFFFB7139),
          shadow: Color(0xFFC2410C),
          accent: Color(0xFFFFF7ED),
          earInner: Color(0xFFFECDD3),
          iris: Color(0xFFF59E0B),
        ),
      CompanionSpecies.otter => const PetPalette(
          highlight: Color(0xFFD6B496),
          primary: Color(0xFFA47551),
          shadow: Color(0xFF6F482B),
          accent: Color(0xFFFDF3E7),
          earInner: Color(0xFFF3D5B5),
          iris: Color(0xFF60A5FA),
        ),
      CompanionSpecies.owl => const PetPalette(
          highlight: Color(0xFFA5B4FC),
          primary: Color(0xFF6366F1),
          shadow: Color(0xFF3730A3),
          accent: Color(0xFFFFFBEB),
          earInner: Color(0xFFE0E7FF),
          iris: Color(0xFFFBBF24),
        ),
      CompanionSpecies.cat => const PetPalette(
          highlight: Color(0xFFFDE68A),
          primary: Color(0xFFFBBF24),
          shadow: Color(0xFFD97706),
          accent: Color(0xFFFFFBEB),
          earInner: Color(0xFFFDA4AF),
          iris: Color(0xFF34D399),
        ),
      CompanionSpecies.bunny => const PetPalette(
          highlight: Color(0xFFFFFFFF),
          primary: Color(0xFFFCE7F3),
          shadow: Color(0xFFF472B6),
          accent: Color(0xFFFFFBFD),
          earInner: Color(0xFFF9A8D4),
          iris: Color(0xFFFB7185),
        ),
      CompanionSpecies.bear => const PetPalette(
          highlight: Color(0xFFFCD34D),
          primary: Color(0xFFD97706),
          shadow: Color(0xFF92400E),
          accent: Color(0xFFFEF3C7),
          earInner: Color(0xFFFDE68A),
          iris: Color(0xFF38BDF8),
        ),
    };
  }

  return switch (theme) {
    PetColorTheme.classic => petPaletteFor(species, PetColorTheme.classic),
    PetColorTheme.peach => const PetPalette(
        highlight: Color(0xFFFFEDD5),
        primary: Color(0xFFFDBA74),
        shadow: Color(0xFFEA580C),
        accent: Color(0xFFFFF7ED),
        earInner: Color(0xFFFECDD3),
        iris: Color(0xFFFB923C),
      ),
    PetColorTheme.lavender => const PetPalette(
        highlight: Color(0xFFEDE9FE),
        primary: Color(0xFFC4B5FD),
        shadow: Color(0xFF7C3AED),
        accent: Color(0xFFFAF5FF),
        earInner: Color(0xFFF5D0FE),
        iris: Color(0xFFA78BFA),
      ),
    PetColorTheme.mint => const PetPalette(
        highlight: Color(0xFFD1FAE5),
        primary: Color(0xFF6EE7B7),
        shadow: Color(0xFF059669),
        accent: Color(0xFFECFDF5),
        earInner: Color(0xFFFBCFE8),
        iris: Color(0xFF34D399),
      ),
    PetColorTheme.sky => const PetPalette(
        highlight: Color(0xFFE0F2FE),
        primary: Color(0xFF7DD3FC),
        shadow: Color(0xFF0284C7),
        accent: Color(0xFFF0F9FF),
        earInner: Color(0xFFBAE6FD),
        iris: Color(0xFF38BDF8),
      ),
    PetColorTheme.cocoa => const PetPalette(
        highlight: Color(0xFFD7B89E),
        primary: Color(0xFF9C6644),
        shadow: Color(0xFF582F0E),
        accent: Color(0xFFFDF0E6),
        earInner: Color(0xFFE6CCB2),
        iris: Color(0xFFF59E0B),
      ),
    PetColorTheme.sakura => const PetPalette(
        highlight: Color(0xFFFCE7F3),
        primary: Color(0xFFF9A8D4),
        shadow: Color(0xFFDB2777),
        accent: Color(0xFFFFF1F2),
        earInner: Color(0xFFFDA4AF),
        iris: Color(0xFFEC4899),
      ),
  };
}

/// Cel-shaded chibi cartoon renderer with ink outlines, custom accessories, and illustrated scenes.
class PetCartoonPainter extends CustomPainter {
  PetCartoonPainter({
    required this.species,
    required this.colorTheme,
    required this.hat,
    required this.glasses,
    required this.neckAccessory,
    required this.backdrop,
    double idleT = 0,
    double actionT = 0,
    required this.reaction,
    required this.isTreatHovering,
    required this.flareMode,
    required this.happiness,
    required this.lookOffset,
    required this.tiltY,
    required this.particles,
    PetIdleAction idleAction = PetIdleAction.none,
    double idleActionT = 0.0,
    this.isNapping = false,
    super.repaint,
    this.idleAnimation,
    this.actionAnimation,
    this.idleActionAnimation,
    this.readIdleAction,
  }) : _idleT = idleT,
       _actionT = actionT,
       _idleAction = idleAction,
       _idleActionT = idleActionT;

  final CompanionSpecies species;
  final PetColorTheme colorTheme;
  final PetHat hat;
  final PetGlasses glasses;
  final PetNeckAccessory neckAccessory;
  final PetBackdrop backdrop;
  final double _idleT;
  final double _actionT;
  final Animation<double>? idleAnimation;
  final Animation<double>? actionAnimation;
  final Animation<double>? idleActionAnimation;
  final PetIdleAction Function()? readIdleAction;

  double get idleT => idleAnimation?.value ?? _idleT;
  double get actionT => actionAnimation?.value ?? _actionT;
  double get idleActionT => idleActionAnimation?.value ?? _idleActionT;
  PetIdleAction get idleAction => readIdleAction?.call() ?? _idleAction;
  final PetReaction reaction;
  final bool isTreatHovering;
  final bool flareMode;
  final int happiness;
  final Offset lookOffset;
  final double tiltY;
  final List<PetParticle> particles;
  final PetIdleAction _idleAction;
  final double _idleActionT;
  final bool isNapping;

  static const Color _inkColor = Color(0xFF332233);
  static final Map<double, Paint> _inkPaints = {};

  static Paint _ink([double strokeWidth = 2.6]) {
    return _inkPaints.putIfAbsent(
      strokeWidth,
      () => Paint()
        ..color = _inkColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.61;

    // 1. Illustrated Sanctuary Scene.
    _drawBackdrop(canvas, size);

    final petScale =
        size.height < 220 ? (size.height / 240.0).clamp(0.75, 1.0) : 1.0;
    if (petScale != 1.0) {
      canvas.save();
      canvas.translate(cx, cy);
      canvas.scale(petScale);
      canvas.translate(-cx, -cy);
    }

    final breath = math.sin(idleT * math.pi * 2);
    final activeIdle = reaction == PetReaction.idle && !isTreatHovering;
    final idlePose = activeIdle
        ? PetIdlePose.compute(
            action: idleAction,
            t: idleActionT,
            idleT: idleT,
            isNapping: isNapping,
            flareMode: flareMode,
          )
        : PetIdlePose.zero;
    final waveBounce =
        (reaction == PetReaction.petting || reaction == PetReaction.eating
                ? -math.sin(actionT * math.pi) * 14
                : 0.0) +
            idlePose.hopY;
    final squash = (reaction == PetReaction.eating
            ? 1.0 + math.sin(actionT * math.pi * 4) * 0.05
            : reaction == PetReaction.petting
                ? 1.0 + math.sin(actionT * math.pi * 2) * 0.035
                : 1.0 + breath * 0.025) +
        idlePose.squashBoost;

    // 2. Ground Shadow Ellipse.
    final shadowScale = (1.0 + waveBounce / 65).clamp(0.75, 1.05);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + idlePose.swayX * 0.3, size.height * 0.855),
        width: 108 * shadowScale,
        height: 20 * shadowScale,
      ),
      Paint()..color = Colors.black.withValues(alpha: flareMode ? 0.34 : 0.16),
    );

    final colors = petPaletteFor(species, colorTheme);
    final parallaxX = tiltY * 16;
    final bodyCenter = Offset(
      cx + parallaxX * 0.35 + idlePose.swayX * 0.45,
      cy + 20 + waveBounce,
    );
    final headCenter = Offset(
      cx + parallaxX + idlePose.swayX,
      cy - 22 + waveBounce + breath * 1.8,
    );

    // 3. Back Layer: Expressive Cartoon Tail or Wings.
    _drawTailOrWings(
      canvas,
      bodyCenter,
      colors,
      breath,
      tailBoost: idlePose.tailBoost,
    );

    // 4. Mid Layer: Chibi Cel-Shaded Torso & Belly.
    _drawBody(canvas, bodyCenter, colors, squash);

    // 5. Optional Neck Accessory tucked between torso and head.
    _drawNeckAccessory(canvas, headCenter, colors);

    // 6–8. Head Assembly (rotates cohesively around neck pivot during idle tilts).
    final hasHeadRoll = idlePose.headRoll.abs() > 0.0005;
    if (hasHeadRoll) {
      canvas.save();
      canvas.translate(headCenter.dx, headCenter.dy + 12);
      canvas.rotate(idlePose.headRoll);
      canvas.translate(-headCenter.dx, -(headCenter.dy + 12));
    }

    _drawEars(
      canvas,
      headCenter,
      colors,
      breath,
      earWiggle: idlePose.earWiggle,
    );
    _drawHead(canvas, headCenter, colors, squash);

    // 7. Species Muzzle/Markings, Glossy Cartoon Eyes, Blush, Smile.
    _drawFaceMask(canvas, headCenter, colors);
    _drawFace(
      canvas,
      headCenter,
      colors,
      lookOffsetOverride: lookOffset + idlePose.lookOffset,
      forceClosedEyes: idlePose.closedEyes,
      forceHappyEyes: idlePose.happyEyes,
      yawnAmount: idlePose.yawnAmount,
    );

    // 8. Eyewear & Headwear.
    _drawGlasses(canvas, headCenter);
    _drawHat(canvas, headCenter, breath);

    if (hasHeadRoll) {
      canvas.restore();
    }

    // 9. Paws in front (rest cleanly over torso/blanket edge).
    _drawPaws(
      canvas,
      bodyCenter,
      colors,
      waveBounce,
      pawWaveLift: idlePose.pawWaveLift,
      pawWaveAngle: idlePose.pawWaveAngle,
    );

    if (petScale != 1.0) {
      canvas.restore();
    }

    // 10. Crisp Vector Cartoon Particles.
    _drawParticles(canvas);
  }

  void _drawBackdrop(Canvas canvas, Size size) {
    final fullRect = Offset.zero & size;
    final drift = math.sin(idleT * math.pi * 2) * 8;

    switch (backdrop) {
      case PetBackdrop.meadow:
        canvas.drawRect(
          fullRect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFBAE6FD), Color(0xFFE0F2FE), Color(0xFFD1FAE5)],
              stops: [0.0, 0.55, 1.0],
            ).createShader(fullRect),
        );
        // Warm sun glow.
        canvas.drawCircle(
          Offset(size.width * 0.85, size.height * 0.22),
          22,
          Paint()..color = const Color(0xFFFDE68A).withValues(alpha: 0.9),
        );
        canvas.drawCircle(
          Offset(size.width * 0.85, size.height * 0.22),
          36,
          Paint()..color = const Color(0xFFFEF3C7).withValues(alpha: 0.45),
        );
        // Drifting cartoon clouds.
        _drawCloud(canvas, Offset(size.width * 0.22 + drift, size.height * 0.23), 1.0);
        _drawCloud(canvas, Offset(size.width * 0.68 - drift * 0.6, size.height * 0.16), 0.75);
        // Layered pastel hills.
        final backHill = Path()
          ..moveTo(0, size.height * 0.72)
          ..quadraticBezierTo(
            size.width * 0.3,
            size.height * 0.58,
            size.width * 0.68,
            size.height * 0.70,
          )
          ..quadraticBezierTo(
            size.width * 0.88,
            size.height * 0.76,
            size.width,
            size.height * 0.66,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        canvas.drawPath(backHill, Paint()..color = const Color(0xFFA7F3D0));

        final frontHill = Path()
          ..moveTo(0, size.height * 0.78)
          ..quadraticBezierTo(
            size.width * 0.5,
            size.height * 0.69,
            size.width,
            size.height * 0.79,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        canvas.drawPath(frontHill, Paint()..color = const Color(0xFF6EE7B7));

        // Tiny cartoon daisies.
        _drawFlower(canvas, Offset(size.width * 0.14, size.height * 0.84), Colors.white);
        _drawFlower(canvas, Offset(size.width * 0.84, size.height * 0.83), const Color(0xFFFDE047));

      case PetBackdrop.cozyRoom:
        canvas.drawRect(
          fullRect,
          Paint()..color = const Color(0xFFFFF7ED),
        );
        // Soft pastel wall stripes.
        final stripePaint = Paint()..color = const Color(0xFFFED7AA).withValues(alpha: 0.35);
        for (double x = 0; x < size.width; x += 28) {
          canvas.drawRect(Rect.fromLTWH(x, 0, 12, size.height * 0.74), stripePaint);
        }
        // Arched sunlit window.
        final winRect = Rect.fromCenter(
          center: Offset(size.width * 0.82, size.height * 0.32),
          width: 58,
          height: 70,
        );
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            winRect,
            topLeft: const Radius.circular(29),
            topRight: const Radius.circular(29),
            bottomLeft: const Radius.circular(6),
            bottomRight: const Radius.circular(6),
          ),
          Paint()..color = const Color(0xFFBAE6FD),
        );
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            winRect,
            topLeft: const Radius.circular(29),
            topRight: const Radius.circular(29),
            bottomLeft: const Radius.circular(6),
            bottomRight: const Radius.circular(6),
          ),
          Paint()
            ..color = const Color(0xFF9A3412).withValues(alpha: 0.45)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
        // Wooden floor.
        canvas.drawRect(
          Rect.fromLTWH(0, size.height * 0.74, size.width, size.height * 0.26),
          Paint()..color = const Color(0xFFE7C6A5),
        );
        canvas.drawLine(
          Offset(0, size.height * 0.74),
          Offset(size.width, size.height * 0.74),
          Paint()
            ..color = const Color(0xFFB48A64)
            ..strokeWidth = 2,
        );
        // Cozy floor rug/cushion under pet.
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width / 2, size.height * 0.855),
            width: 148,
            height: 30,
          ),
          Paint()..color = const Color(0xFFFDA4AF).withValues(alpha: 0.7),
        );

      case PetBackdrop.starry:
        canvas.drawRect(
          fullRect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4C1D95)],
            ).createShader(fullRect),
        );
        // Crescent moon.
        final moonCenter = Offset(size.width * 0.82, size.height * 0.22);
        canvas.drawCircle(moonCenter, 18, Paint()..color = const Color(0xFFFEF08A));
        canvas.drawCircle(
          moonCenter + const Offset(7, -4),
          15,
          Paint()..color = const Color(0xFF232056),
        );
        // Twinkling cartoon stars.
        final starSpots = [
          Offset(size.width * 0.16, size.height * 0.20),
          Offset(size.width * 0.34, size.height * 0.14),
          Offset(size.width * 0.56, size.height * 0.19),
          Offset(size.width * 0.24, size.height * 0.38),
          Offset(size.width * 0.72, size.height * 0.37),
          Offset(size.width * 0.88, size.height * 0.45),
        ];
        for (var i = 0; i < starSpots.length; i++) {
          final pulse = 0.7 + 0.3 * math.sin(idleT * math.pi * 2 + i);
          _drawFourPointStar(
            canvas,
            starSpots[i],
            (i.isEven ? 6.5 : 4.5) * pulse,
            const Color(0xFFFEF08A).withValues(alpha: 0.85),
          );
        }
        // Soft cloud mounds at horizon.
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * 0.2, size.height * 0.90),
            width: size.width * 0.7,
            height: 70,
          ),
          Paint()..color = const Color(0xFF6D28D9).withValues(alpha: 0.45),
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * 0.8, size.height * 0.92),
            width: size.width * 0.7,
            height: 70,
          ),
          Paint()..color = const Color(0xFF5B21B6).withValues(alpha: 0.5),
        );

      case PetBackdrop.sakura:
        canvas.drawRect(
          fullRect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFCE7F3), Color(0xFFFFF1F2), Color(0xFFE0F2FE)],
            ).createShader(fullRect),
        );
        // Soft blossom hills.
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * 0.3, size.height * 0.92),
            width: size.width * 0.9,
            height: 82,
          ),
          Paint()..color = const Color(0xFFFBCFE8).withValues(alpha: 0.75),
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * 0.78, size.height * 0.93),
            width: size.width * 0.85,
            height: 80,
          ),
          Paint()..color = const Color(0xFFF9A8D4).withValues(alpha: 0.55),
        );
        // Blossom branch top-right.
        final branchPaint = Paint()
          ..color = const Color(0xFF78350F)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round;
        canvas.drawPath(
          Path()
            ..moveTo(size.width + 4, size.height * 0.16)
            ..quadraticBezierTo(
              size.width * 0.84,
              size.height * 0.25,
              size.width * 0.68,
              size.height * 0.20,
            ),
          branchPaint,
        );
        _drawFlower(canvas, Offset(size.width * 0.73, size.height * 0.20), const Color(0xFFF9A8D4), radius: 7);
        _drawFlower(canvas, Offset(size.width * 0.84, size.height * 0.23), const Color(0xFFF472B6), radius: 8);
        _drawFlower(canvas, Offset(size.width * 0.92, size.height * 0.16), const Color(0xFFFBCFE8), radius: 7);
        // Floating petals.
        for (var i = 0; i < 5; i++) {
          final px = size.width * (0.15 + i * 0.18) + drift * (i.isEven ? 1 : -1);
          final py = (size.height * (0.28 + (i % 3) * 0.16) + idleT * 26) %
              (size.height * 0.82);
          canvas.save();
          canvas.translate(px, py);
          canvas.rotate(0.4 + i);
          canvas.drawOval(
            Rect.fromCenter(center: Offset.zero, width: 7, height: 4),
            Paint()..color = const Color(0xFFF472B6).withValues(alpha: 0.65),
          );
          canvas.restore();
        }
    }

    // Calming Flare Mode sanctuary veil & halo.
    if (flareMode) {
      canvas.drawRect(
        fullRect,
        Paint()..color = const Color(0xFF0F172A).withValues(alpha: 0.42),
      );
      canvas.drawCircle(
        Offset(size.width / 2, size.height * 0.56),
        104,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFF5EEAD4).withValues(alpha: 0.28),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width / 2, size.height * 0.56),
              radius: 104,
            ),
          ),
      );
    }
  }

  void _drawCloud(Canvas canvas, Offset center, double scale) {
    final p = Paint()..color = Colors.white.withValues(alpha: 0.88);
    canvas.drawCircle(center + Offset(-14 * scale, 2 * scale), 11 * scale, p);
    canvas.drawCircle(center + Offset(0, -4 * scale), 15 * scale, p);
    canvas.drawCircle(center + Offset(15 * scale, 3 * scale), 10 * scale, p);
    canvas.drawRect(
      Rect.fromCenter(
        center: center + Offset(0, 6 * scale),
        width: 30 * scale,
        height: 12 * scale,
      ),
      p,
    );
  }

  void _drawFlower(Canvas canvas, Offset center, Color petalColor, {double radius = 4.5}) {
    final p = Paint()..color = petalColor;
    for (var i = 0; i < 5; i++) {
      final a = i * (math.pi * 2 / 5);
      canvas.drawCircle(
        center + Offset(math.cos(a) * radius, math.sin(a) * radius),
        radius * 0.65,
        p,
      );
    }
    canvas.drawCircle(center, radius * 0.52, Paint()..color = const Color(0xFFFACC15));
  }

  void _drawFourPointStar(Canvas canvas, Offset center, double r, Color color) {
    final path = Path()
      ..moveTo(center.dx, center.dy - r)
      ..quadraticBezierTo(center.dx, center.dy, center.dx + r, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + r)
      ..quadraticBezierTo(center.dx, center.dy, center.dx - r, center.dy)
      ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - r)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _drawTailOrWings(
    Canvas canvas,
    Offset bodyCenter,
    PetPalette colors,
    double breath, {
    double tailBoost = 0.0,
  }) {
    final wagSpeed = (reaction == PetReaction.petting
            ? math.sin(actionT * math.pi * 6)
            : breath) +
        tailBoost;

    if (species == CompanionSpecies.owl) {
      for (final side in [-1.0, 1.0]) {
        canvas.save();
        canvas.translate(bodyCenter.dx + side * 34, bodyCenter.dy - 4);
        canvas.rotate(side * (0.28 + wagSpeed * 0.16));
        final wing = Path()
          ..moveTo(0, -16)
          ..quadraticBezierTo(side * 22, -4, side * 14, 22)
          ..quadraticBezierTo(side * 4, 26, -side * 2, 12)
          ..close();
        canvas.drawPath(wing, Paint()..color = colors.primary);
        canvas.drawPath(wing, _ink());
        canvas.restore();
      }
      return;
    }

    if (species == CompanionSpecies.bunny) {
      final puff = bodyCenter + const Offset(34, 14);
      canvas.drawCircle(puff, 14, Paint()..color = colors.accent);
      canvas.drawCircle(puff, 14, _ink());
      return;
    }

    if (species == CompanionSpecies.bear) {
      final pom = bodyCenter + const Offset(34, 15);
      canvas.drawCircle(pom, 11, Paint()..color = colors.shadow);
      canvas.drawCircle(pom, 11, _ink());
      return;
    }

    canvas.save();
    canvas.translate(bodyCenter.dx + 30, bodyCenter.dy + 13);
    canvas.rotate(0.3 + wagSpeed * 0.3);

    if (species == CompanionSpecies.cat) {
      final catTail = Path()
        ..moveTo(0, 0)
        ..cubicTo(22, -4, 34, -28, 22, -42)
        ..cubicTo(15, -48, 8, -42, 13, -34)
        ..cubicTo(19, -25, 10, -10, -2, -8)
        ..close();
      canvas.drawPath(catTail, Paint()..color = colors.primary);
      canvas.drawCircle(
        const Offset(19, -39),
        5.5,
        Paint()..color = colors.accent,
      );
      canvas.drawPath(catTail, _ink());
    } else if (species == CompanionSpecies.otter) {
      final otterTail = Path()
        ..moveTo(-2, -6)
        ..quadraticBezierTo(28, -2, 38, 12)
        ..quadraticBezierTo(26, 20, -2, 8)
        ..close();
      canvas.drawPath(otterTail, Paint()..color = colors.primary);
      canvas.drawPath(otterTail, _ink());
    } else {
      // Fluffy Fox Tail with cream tip.
      final foxTail = Path()
        ..moveTo(0, 4)
        ..cubicTo(16, -26, 46, -28, 42, -6)
        ..cubicTo(40, 12, 16, 18, 0, 10)
        ..close();
      canvas.drawPath(foxTail, Paint()..color = colors.primary);
      canvas.save();
      canvas.clipPath(foxTail);
      canvas.drawCircle(
        const Offset(36, -9),
        14,
        Paint()..color = colors.accent,
      );
      canvas.restore();
      canvas.drawPath(foxTail, _ink());
    }
    canvas.restore();
  }

  void _drawBody(
    Canvas canvas,
    Offset bodyCenter,
    PetPalette colors,
    double squash,
  ) {
    final w = 78 * squash;
    final h = 64 / squash;
    final bodyPath = Path()
      ..moveTo(bodyCenter.dx, bodyCenter.dy - h * 0.48)
      ..cubicTo(
        bodyCenter.dx + w * 0.45,
        bodyCenter.dy - h * 0.46,
        bodyCenter.dx + w * 0.56,
        bodyCenter.dy + h * 0.15,
        bodyCenter.dx + w * 0.42,
        bodyCenter.dy + h * 0.42,
      )
      ..cubicTo(
        bodyCenter.dx + w * 0.25,
        bodyCenter.dy + h * 0.54,
        bodyCenter.dx - w * 0.25,
        bodyCenter.dy + h * 0.54,
        bodyCenter.dx - w * 0.42,
        bodyCenter.dy + h * 0.42,
      )
      ..cubicTo(
        bodyCenter.dx - w * 0.56,
        bodyCenter.dy + h * 0.15,
        bodyCenter.dx - w * 0.45,
        bodyCenter.dy - h * 0.46,
        bodyCenter.dx,
        bodyCenter.dy - h * 0.48,
      )
      ..close();

    canvas.drawPath(bodyPath, Paint()..color = colors.primary);

    // Soft cel-shaded lower-right crescent inside body clip.
    canvas.save();
    canvas.clipPath(bodyPath);
    canvas.drawCircle(
      bodyCenter + Offset(w * 0.24, h * 0.26),
      w * 0.55,
      Paint()..color = colors.shadow.withValues(alpha: 0.28),
    );
    // Belly patch.
    final bellyRect = Rect.fromCenter(
      center: bodyCenter + const Offset(0, 7),
      width: w * 0.62,
      height: h * 0.68,
    );
    canvas.drawOval(bellyRect, Paint()..color = colors.accent);
    if (species == CompanionSpecies.owl) {
      // Cute feather scallops on owl belly.
      final featherPaint = Paint()
        ..color = colors.shadow.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      for (final dx in [-10.0, 0.0, 10.0]) {
        canvas.drawArc(
          Rect.fromCenter(
            center: bodyCenter + Offset(dx, 6),
            width: 9,
            height: 7,
          ),
          0.1,
          math.pi - 0.2,
          false,
          featherPaint,
        );
      }
    }
    canvas.restore();

    // Cozy Flare Mode draped blanket over lower torso.
    if (flareMode) {
      final blanketPath = Path()
        ..moveTo(bodyCenter.dx - w * 0.49, bodyCenter.dy - 2)
        ..quadraticBezierTo(
          bodyCenter.dx,
          bodyCenter.dy + 13,
          bodyCenter.dx + w * 0.49,
          bodyCenter.dy - 2,
        )
        ..lineTo(bodyCenter.dx + w * 0.45, bodyCenter.dy + h * 0.42)
        ..quadraticBezierTo(
          bodyCenter.dx,
          bodyCenter.dy + h * 0.56,
          bodyCenter.dx - w * 0.45,
          bodyCenter.dy + h * 0.42,
        )
        ..close();
      canvas.drawPath(
        blanketPath,
        Paint()..color = const Color(0xFF14B8A6),
      );
      canvas.drawPath(blanketPath, _ink());
    }

    canvas.drawPath(bodyPath, _ink());
  }

  void _drawNeckAccessory(
    Canvas canvas,
    Offset headCenter,
    PetPalette colors,
  ) {
    if (neckAccessory == PetNeckAccessory.none) return;
    final neck = headCenter + const Offset(0, 33);

    switch (neckAccessory) {
      case PetNeckAccessory.none:
        return;
      case PetNeckAccessory.scarf:
        final tail = Path()
          ..moveTo(neck.dx + 10, neck.dy + 2)
          ..lineTo(neck.dx + 22, neck.dy + 24)
          ..lineTo(neck.dx + 7, neck.dy + 25)
          ..lineTo(neck.dx + 2, neck.dy + 4)
          ..close();
        canvas.drawPath(tail, Paint()..color = const Color(0xFFFB7185));
        canvas.drawPath(tail, _ink());

        final band = RRect.fromRectAndRadius(
          Rect.fromCenter(center: neck, width: 58, height: 15),
          const Radius.circular(8),
        );
        canvas.drawRRect(band, Paint()..color = const Color(0xFFF43F5E));
        // Scarf stripe.
        canvas.drawLine(
          neck + const Offset(-14, -5),
          neck + const Offset(-10, 5),
          Paint()
            ..color = const Color(0xFFFDE68A)
            ..strokeWidth = 3.5
            ..strokeCap = StrokeCap.round,
        );
        canvas.drawRRect(band, _ink());

      case PetNeckAccessory.bowtie:
        for (final side in [-1.0, 1.0]) {
          final wing = Path()
            ..moveTo(neck.dx, neck.dy + 2)
            ..lineTo(neck.dx + side * 18, neck.dy - 7)
            ..lineTo(neck.dx + side * 18, neck.dy + 11)
            ..close();
          canvas.drawPath(wing, Paint()..color = const Color(0xFFEC4899));
          canvas.drawPath(wing, _ink());
        }
        canvas.drawCircle(
          neck + const Offset(0, 2),
          5.5,
          Paint()..color = const Color(0xFFF472B6),
        );
        canvas.drawCircle(neck + const Offset(0, 2), 5.5, _ink());

      case PetNeckAccessory.bandana:
        final kerchief = Path()
          ..moveTo(neck.dx - 28, neck.dy - 2)
          ..quadraticBezierTo(neck.dx, neck.dy + 5, neck.dx + 28, neck.dy - 2)
          ..lineTo(neck.dx, neck.dy + 24)
          ..close();
        canvas.drawPath(kerchief, Paint()..color = const Color(0xFF38BDF8));
        canvas.drawCircle(
          neck + const Offset(0, 10),
          2.5,
          Paint()..color = Colors.white,
        );
        canvas.drawCircle(
          neck + const Offset(-9, 6),
          2,
          Paint()..color = Colors.white,
        );
        canvas.drawCircle(
          neck + const Offset(9, 6),
          2,
          Paint()..color = Colors.white,
        );
        canvas.drawPath(kerchief, _ink());

      case PetNeckAccessory.collar:
        final band = RRect.fromRectAndRadius(
          Rect.fromCenter(center: neck, width: 54, height: 11),
          const Radius.circular(6),
        );
        canvas.drawRRect(band, Paint()..color = const Color(0xFFEF4444));
        canvas.drawRRect(band, _ink());
        final bell = neck + const Offset(0, 9);
        canvas.drawCircle(bell, 7.5, Paint()..color = const Color(0xFFFACC15));
        canvas.drawCircle(
          bell + const Offset(-2, -2),
          2.2,
          Paint()..color = Colors.white,
        );
        canvas.drawCircle(bell, 7.5, _ink());
    }
  }

  void _drawEars(
    Canvas canvas,
    Offset headCenter,
    PetPalette colors,
    double breath, {
    double earWiggle = 0.0,
  }) {
    if (species == CompanionSpecies.otter || species == CompanionSpecies.bear) {
      final radius = species == CompanionSpecies.bear ? 15.0 : 12.0;
      final offset = species == CompanionSpecies.bear
          ? const Offset(32, -28)
          : const Offset(34, -22);
      for (final side in [-1.0, 1.0]) {
        final c = headCenter +
            Offset(side * offset.dx, offset.dy + (side > 0 ? earWiggle * 6 : -earWiggle * 3));
        canvas.drawCircle(c, radius, Paint()..color = colors.primary);
        canvas.drawCircle(c, radius, _ink());
        canvas.drawCircle(c, radius * 0.52, Paint()..color = colors.earInner);
      }
      return;
    }

    if (species == CompanionSpecies.bunny) {
      for (final side in [-1.0, 1.0]) {
        canvas.save();
        canvas.translate(headCenter.dx + side * 20, headCenter.dy - 30);
        // Cute asymmetric ear tilt: right ear gently flops outward.
        final tilt = (side > 0 ? 0.38 + breath * 0.06 : -0.14 - breath * 0.04) +
            side * earWiggle * 0.85;
        canvas.rotate(tilt);
        final earRect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(0, -24), width: 22, height: 50),
          const Radius.circular(11),
        );
        canvas.drawRRect(earRect, Paint()..color = colors.primary);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: const Offset(0, -22), width: 11, height: 34),
            const Radius.circular(6),
          ),
          Paint()..color = colors.earInner,
        );
        canvas.drawRRect(earRect, _ink());
        canvas.restore();
      }
      return;
    }

    if (species == CompanionSpecies.owl) {
      // Feathered ear tufts.
      for (final side in [-1.0, 1.0]) {
        canvas.save();
        final anchor = Offset(headCenter.dx + side * 24, headCenter.dy - 24);
        canvas.translate(anchor.dx, anchor.dy);
        canvas.rotate(side * earWiggle * 0.6);
        canvas.translate(-anchor.dx, -anchor.dy);
        final tuft = Path()
          ..moveTo(headCenter.dx + side * 22, headCenter.dy - 28)
          ..quadraticBezierTo(
            headCenter.dx + side * 38,
            headCenter.dy - 46,
            headCenter.dx + side * 42,
            headCenter.dy - 32,
          )
          ..quadraticBezierTo(
            headCenter.dx + side * 40,
            headCenter.dy - 20,
            headCenter.dx + side * 26,
            headCenter.dy - 16,
          )
          ..close();
        canvas.drawPath(tuft, Paint()..color = colors.shadow);
        canvas.drawPath(tuft, _ink());
        canvas.restore();
      }
      return;
    }

    // Fox & Cat: Softly rounded cartoon ears with inner pink.
    for (final side in [-1.0, 1.0]) {
      canvas.save();
      final pivot = Offset(headCenter.dx + side * 22, headCenter.dy - 24);
      canvas.translate(pivot.dx, pivot.dy);
      canvas.rotate(side * earWiggle * (side > 0 ? 1.0 : 0.45));
      canvas.translate(-pivot.dx, -pivot.dy);

      final ear = Path()
        ..moveTo(headCenter.dx + side * 16, headCenter.dy - 30)
        ..quadraticBezierTo(
          headCenter.dx + side * 36,
          headCenter.dy - 58,
          headCenter.dx + side * 42,
          headCenter.dy - 16,
        )
        ..quadraticBezierTo(
          headCenter.dx + side * 28,
          headCenter.dy - 14,
          headCenter.dx + side * 16,
          headCenter.dy - 30,
        )
        ..close();
      canvas.drawPath(ear, Paint()..color = colors.primary);
      if (species == CompanionSpecies.fox) {
        // Dark brown cartoon ear tip.
        canvas.save();
        canvas.clipPath(ear);
        canvas.drawCircle(
          headCenter + Offset(side * 34, -46),
          12,
          Paint()..color = _inkColor,
        );
        canvas.restore();
      }
      final inner = Path()
        ..moveTo(headCenter.dx + side * 21, headCenter.dy - 27)
        ..quadraticBezierTo(
          headCenter.dx + side * 32,
          headCenter.dy - 42,
          headCenter.dx + side * 36,
          headCenter.dy - 19,
        )
        ..close();
      canvas.drawPath(inner, Paint()..color = colors.earInner);
      canvas.drawPath(ear, _ink());
      canvas.restore();
    }
  }

  void _drawHead(
    Canvas canvas,
    Offset headCenter,
    PetPalette colors,
    double squash,
  ) {
    final w = 96 * squash;
    final h = 78 / squash;

    // Plump chibi cheek silhouette (wider lower cheeks, soft rounded forehead).
    final headPath = Path()
      ..moveTo(headCenter.dx, headCenter.dy - h * 0.48)
      ..cubicTo(
        headCenter.dx + w * 0.42,
        headCenter.dy - h * 0.48,
        headCenter.dx + w * 0.54,
        headCenter.dy - h * 0.08,
        headCenter.dx + w * 0.52,
        headCenter.dy + h * 0.16,
      )
      ..cubicTo(
        headCenter.dx + w * 0.50,
        headCenter.dy + h * 0.46,
        headCenter.dx + w * 0.24,
        headCenter.dy + h * 0.50,
        headCenter.dx,
        headCenter.dy + h * 0.49,
      )
      ..cubicTo(
        headCenter.dx - w * 0.24,
        headCenter.dy + h * 0.50,
        headCenter.dx - w * 0.50,
        headCenter.dy + h * 0.46,
        headCenter.dx - w * 0.52,
        headCenter.dy + h * 0.16,
      )
      ..cubicTo(
        headCenter.dx - w * 0.54,
        headCenter.dy - h * 0.08,
        headCenter.dx - w * 0.42,
        headCenter.dy - h * 0.48,
        headCenter.dx,
        headCenter.dy - h * 0.48,
      )
      ..close();

    canvas.drawPath(headPath, Paint()..color = colors.primary);

    // Soft cel-shading inside clipped head.
    canvas.save();
    canvas.clipPath(headPath);
    canvas.drawCircle(
      headCenter + Offset(-w * 0.22, -h * 0.24),
      w * 0.46,
      Paint()..color = colors.highlight.withValues(alpha: 0.55),
    );
    canvas.drawArc(
      Rect.fromCenter(center: headCenter + Offset(w * 0.1, h * 0.1), width: w * 1.05, height: h * 0.95),
      0.15,
      math.pi * 0.85,
      false,
      Paint()
        ..color = colors.shadow.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10,
    );
    canvas.restore();

    canvas.drawPath(headPath, _ink());

    // Cute cartoon forehead hair tuft when not covered by beanie/beret.
    if (hat != PetHat.beanie && hat != PetHat.beret) {
      final tuft = Path()
        ..moveTo(headCenter.dx - 4, headCenter.dy - h * 0.47)
        ..quadraticBezierTo(
          headCenter.dx - 1,
          headCenter.dy - h * 0.60,
          headCenter.dx + 6,
          headCenter.dy - h * 0.51,
        );
      canvas.drawPath(tuft, Paint()..color = colors.primary);
      canvas.drawPath(tuft, _ink());
    }
  }

  void _drawFaceMask(Canvas canvas, Offset headCenter, PetPalette colors) {
    if (species == CompanionSpecies.owl) {
      for (final side in [-1.0, 1.0]) {
        canvas.drawCircle(
          headCenter + Offset(side * 16, 0),
          17,
          Paint()..color = colors.accent,
        );
      }
      return;
    }

    if (species == CompanionSpecies.fox) {
      // Soft cream fox cheek swoops.
      for (final side in [-1.0, 1.0]) {
        final cheek = Path()
          ..moveTo(headCenter.dx, headCenter.dy + 8)
          ..quadraticBezierTo(
            headCenter.dx + side * 24,
            headCenter.dy + 4,
            headCenter.dx + side * 46,
            headCenter.dy + 12,
          )
          ..quadraticBezierTo(
            headCenter.dx + side * 34,
            headCenter.dy + 35,
            headCenter.dx,
            headCenter.dy + 36,
          )
          ..close();
        canvas.drawPath(cheek, Paint()..color = colors.accent);
      }
      return;
    }

    // Muzzle / cheek cloud highlight for otter, cat, bunny, bear.
    canvas.drawOval(
      Rect.fromCenter(
        center: headCenter + const Offset(0, 14),
        width: species == CompanionSpecies.cat ? 44 : 52,
        height: 29,
      ),
      Paint()..color = colors.accent.withValues(alpha: 0.94),
    );

    if (species == CompanionSpecies.cat) {
      // Cute tabby forehead stripes & whiskers.
      final stripe = Paint()
        ..color = colors.shadow.withValues(alpha: 0.65)
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round;
      for (final dx in [-7.0, 0.0, 7.0]) {
        canvas.drawLine(
          headCenter + Offset(dx, -29),
          headCenter + Offset(dx * 0.7, -21),
          stripe,
        );
      }
      final whisker = Paint()
        ..color = _inkColor.withValues(alpha: 0.65)
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;
      for (final side in [-1.0, 1.0]) {
        canvas.drawLine(
          headCenter + Offset(side * 30, 8),
          headCenter + Offset(side * 45, 5),
          whisker,
        );
        canvas.drawLine(
          headCenter + Offset(side * 30, 14),
          headCenter + Offset(side * 45, 16),
          whisker,
        );
      }
    }
  }

  void _drawFace(
    Canvas canvas,
    Offset headCenter,
    PetPalette colors, {
    Offset? lookOffsetOverride,
    bool forceClosedEyes = false,
    bool forceHappyEyes = false,
    double yawnAmount = 0.0,
  }) {
    final effectiveLookOffset = lookOffsetOverride ?? lookOffset;
    final isEating = reaction == PetReaction.eating;
    final isResting = reaction == PetReaction.resting || forceClosedEyes;
    final isPetting = reaction == PetReaction.petting || forceHappyEyes;
    final isBlinking = idleT > 0.945 && !isTreatHovering;

    // Rosy cheek blush ovals.
    final blushAlpha = isPetting ? 0.62 : (happiness >= 75 ? 0.38 : 0.22);
    for (final side in [-1.0, 1.0]) {
      final blushCenter = headCenter + Offset(side * 27, 11);
      canvas.drawOval(
        Rect.fromCenter(center: blushCenter, width: 15, height: 8.5),
        Paint()..color = const Color(0xFFFB7185).withValues(alpha: blushAlpha),
      );
      if (isPetting) {
        // Playful cartoon blush hatch marks.
        final hatch = Paint()
          ..color = const Color(0xFFE11D48).withValues(alpha: 0.6)
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          blushCenter + const Offset(-4, 2),
          blushCenter + const Offset(-1, -2),
          hatch,
        );
        canvas.drawLine(
          blushCenter + const Offset(2, 2),
          blushCenter + const Offset(5, -2),
          hatch,
        );
      }
    }

    // Glossy Kawaii Cartoon Eyes (stay open & sparkling in idle/happy states!).
    for (final side in [-1.0, 1.0]) {
      final eyeCenter = headCenter + Offset(side * 18, -1);
      if (isResting || isBlinking) {
        canvas.drawArc(
          Rect.fromCenter(center: eyeCenter + const Offset(0, 1), width: 15, height: 8),
          0.15,
          math.pi - 0.3,
          false,
          _ink(2.8),
        );
      } else if (isPetting) {
        // Joyful ^ ^ curved eyes when actively stroked/petted.
        canvas.drawArc(
          Rect.fromCenter(center: eyeCenter + const Offset(0, 4), width: 15, height: 11),
          math.pi + 0.25,
          math.pi - 0.5,
          false,
          _ink(3.0),
        );
      } else {
        final w = isTreatHovering ? 16.5 : 14.5;
        final h = isTreatHovering ? 19.5 : 17.5;
        final eyeRect = Rect.fromCenter(center: eyeCenter, width: w, height: h);
        canvas.drawOval(eyeRect, Paint()..color = const Color(0xFF231723));

        // Colored lower iris crescent inside clipped eye.
        canvas.save();
        canvas.clipPath(Path()..addOval(eyeRect));
        canvas.drawCircle(
          eyeCenter + const Offset(0, 7) + effectiveLookOffset * 0.45,
          w * 0.46,
          Paint()..color = colors.iris.withValues(alpha: 0.78),
        );
        canvas.drawCircle(
          eyeCenter + effectiveLookOffset * 0.45,
          w * 0.26,
          Paint()..color = const Color(0xFF1A101A),
        );
        canvas.restore();

        // Catchlight highlights.
        if (isTreatHovering) {
          _drawFourPointStar(
            canvas,
            eyeCenter + const Offset(-2.5, -3) + effectiveLookOffset * 0.35,
            4.6,
            Colors.white,
          );
        } else {
          canvas.drawCircle(
            eyeCenter + const Offset(-3.2, -3.6) + effectiveLookOffset * 0.4,
            3.3,
            Paint()..color = Colors.white,
          );
        }
        canvas.drawCircle(
          eyeCenter + const Offset(3.2, 3.8) + effectiveLookOffset * 0.3,
          1.5,
          Paint()..color = Colors.white.withValues(alpha: 0.9),
        );
        // Cute tiny outer lash curve.
        canvas.drawArc(
          eyeRect.inflate(1.5),
          side < 0 ? math.pi * 1.15 : -math.pi * 0.28,
          0.35,
          false,
          Paint()
            ..color = _inkColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // Nose / Beak.
    if (species == CompanionSpecies.owl) {
      final beak = Path()
        ..moveTo(headCenter.dx - 6, headCenter.dy + 4)
        ..quadraticBezierTo(headCenter.dx, headCenter.dy + 2, headCenter.dx + 6, headCenter.dy + 4)
        ..lineTo(headCenter.dx, headCenter.dy + 13)
        ..close();
      canvas.drawPath(beak, Paint()..color = const Color(0xFFFBBF24));
      canvas.drawPath(beak, _ink(2.0));
    } else {
      final noseCenter = headCenter + const Offset(0, 8.5);
      final nose = Path()
        ..moveTo(noseCenter.dx - 4.8, noseCenter.dy - 2.5)
        ..quadraticBezierTo(noseCenter.dx, noseCenter.dy - 4.2, noseCenter.dx + 4.8, noseCenter.dy - 2.5)
        ..quadraticBezierTo(noseCenter.dx + 4, noseCenter.dy + 3, noseCenter.dx, noseCenter.dy + 4.2)
        ..quadraticBezierTo(noseCenter.dx - 4, noseCenter.dy + 3, noseCenter.dx - 4.8, noseCenter.dy - 2.5)
        ..close();
      canvas.drawPath(
        nose,
        Paint()
          ..color = species == CompanionSpecies.bunny
              ? const Color(0xFFFB7185)
              : _inkColor,
      );
      canvas.drawCircle(
        noseCenter + const Offset(-1.5, -1),
        1.1,
        Paint()..color = Colors.white.withValues(alpha: 0.75),
      );
    }

    // Mouth: Open happy mouth when eating or treat hovering, kawaii ':3' smile otherwise.
    final mouthCenter = headCenter + const Offset(0, 17);
    if (isTreatHovering) {
      final openRect = Rect.fromCenter(center: mouthCenter + const Offset(0, 2), width: 14, height: 12);
      canvas.drawOval(openRect, Paint()..color = const Color(0xFF9F1239));
      canvas.drawOval(
        Rect.fromCenter(center: mouthCenter + const Offset(0, 5), width: 9, height: 6),
        Paint()..color = const Color(0xFFFB7185),
      );
      canvas.drawOval(openRect, _ink(2.0));
    } else if (isEating) {
      final chomp = (math.sin(actionT * math.pi * 6).abs() * 8) + 4;
      final openRect = Rect.fromCenter(center: mouthCenter + const Offset(0, 2), width: 14, height: chomp);
      canvas.drawOval(openRect, Paint()..color = const Color(0xFF9F1239));
      canvas.drawOval(openRect, _ink(2.0));
    } else if (yawnAmount > 0.08 && species != CompanionSpecies.owl) {
      final yawnH = 3.5 + yawnAmount * 9.5;
      final yawnW = 8.0 + yawnAmount * 4.5;
      final yawnRect = Rect.fromCenter(
        center: mouthCenter + const Offset(0, 1.5),
        width: yawnW,
        height: yawnH,
      );
      canvas.drawOval(yawnRect, Paint()..color = const Color(0xFF9F1239));
      canvas.drawOval(
        Rect.fromCenter(
          center: mouthCenter + Offset(0, 2 + yawnH * 0.2),
          width: yawnW * 0.65,
          height: yawnH * 0.48,
        ),
        Paint()..color = const Color(0xFFFB7185),
      );
      canvas.drawOval(yawnRect, _ink(2.0));
    } else if (species != CompanionSpecies.owl) {
      // Adorable ':3' W-smile.
      final smilePaint = Paint()
        ..color = _inkColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCenter(center: mouthCenter + const Offset(-4.5, -2), width: 9, height: 7),
        0.1,
        math.pi - 0.15,
        false,
        smilePaint,
      );
      canvas.drawArc(
        Rect.fromCenter(center: mouthCenter + const Offset(4.5, -2), width: 9, height: 7),
        0.05,
        math.pi - 0.15,
        false,
        smilePaint,
      );
    }
  }

  void _drawGlasses(Canvas canvas, Offset headCenter) {
    if (glasses == PetGlasses.none) return;
    final left = headCenter + const Offset(-18, -1);
    final right = headCenter + const Offset(18, -1);

    switch (glasses) {
      case PetGlasses.none:
        return;
      case PetGlasses.round:
        final lensPaint = Paint()..color = const Color(0xFF93C5FD).withValues(alpha: 0.25);
        final framePaint = Paint()
          ..color = _inkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6;
        for (final c in [left, right]) {
          canvas.drawCircle(c, 12.5, lensPaint);
          canvas.drawLine(
            c + const Offset(-6, -5),
            c + const Offset(-2, -9),
            Paint()
              ..color = Colors.white.withValues(alpha: 0.7)
              ..strokeWidth = 2
              ..strokeCap = StrokeCap.round,
          );
          canvas.drawCircle(c, 12.5, framePaint);
        }
        canvas.drawLine(left + const Offset(12.5, 0), right + const Offset(-12.5, 0), framePaint);

      case PetGlasses.heart:
        for (final c in [left, right]) {
          final heart = _heartPath(c + const Offset(0, 1), 13.5);
          canvas.drawPath(heart, Paint()..color = const Color(0xFFFB7185).withValues(alpha: 0.78));
          canvas.drawPath(
            heart,
            Paint()
              ..color = const Color(0xFF9F1239)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.2,
          );
        }
        canvas.drawLine(
          left + const Offset(11, -2),
          right + const Offset(-11, -2),
          Paint()
            ..color = const Color(0xFF9F1239)
            ..strokeWidth = 2.2,
        );

      case PetGlasses.star:
        for (final c in [left, right]) {
          final star = _fivePointStarPath(c, 14.5, 7.5);
          canvas.drawPath(star, Paint()..color = const Color(0xFFFACC15).withValues(alpha: 0.85));
          canvas.drawPath(
            star,
            Paint()
              ..color = const Color(0xFF92400E)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.0
              ..strokeJoin = StrokeJoin.round,
          );
        }
        canvas.drawLine(
          left + const Offset(10, 0),
          right + const Offset(-10, 0),
          Paint()
            ..color = const Color(0xFF92400E)
            ..strokeWidth = 2.2,
        );
    }
  }

  void _drawHat(Canvas canvas, Offset headCenter, double breath) {
    if (hat == PetHat.none) return;
    final crown = headCenter + const Offset(0, -35);

    switch (hat) {
      case PetHat.none:
        return;
      case PetHat.beanie:
        final dome = Path()
          ..moveTo(crown.dx - 27, crown.dy + 4)
          ..cubicTo(
            crown.dx - 24,
            crown.dy - 24,
            crown.dx + 24,
            crown.dy - 24,
            crown.dx + 27,
            crown.dy + 4,
          )
          ..close();
        canvas.drawPath(dome, Paint()..color = const Color(0xFFEF4444));
        canvas.drawPath(dome, _ink());
        // Fluffy pom-pom.
        canvas.drawCircle(
          crown + const Offset(0, -21),
          8.5,
          Paint()..color = const Color(0xFFFEF3C7),
        );
        canvas.drawCircle(crown + const Offset(0, -21), 8.5, _ink());
        // Ribbed brim cuff.
        final cuff = RRect.fromRectAndRadius(
          Rect.fromCenter(center: crown + const Offset(0, 4), width: 60, height: 13),
          const Radius.circular(6),
        );
        canvas.drawRRect(cuff, Paint()..color = const Color(0xFFFEF3C7));
        canvas.drawRRect(cuff, _ink());

      case PetHat.bow:
        canvas.save();
        canvas.translate(crown.dx - 16, crown.dy + 2);
        canvas.rotate(-0.28);
        for (final side in [-1.0, 1.0]) {
          final loop = Path()
            ..moveTo(0, 0)
            ..cubicTo(side * 16, -14, side * 22, 8, 0, 4)
            ..close();
          canvas.drawPath(loop, Paint()..color = const Color(0xFFF472B6));
          canvas.drawPath(loop, _ink());
        }
        canvas.drawCircle(Offset.zero, 5, Paint()..color = const Color(0xFFEC4899));
        canvas.drawCircle(Offset.zero, 5, _ink());
        canvas.restore();

      case PetHat.crown:
        final c = Path()
          ..moveTo(crown.dx - 19, crown.dy + 2)
          ..lineTo(crown.dx - 22, crown.dy - 17)
          ..lineTo(crown.dx - 8, crown.dy - 7)
          ..lineTo(crown.dx, crown.dy - 22)
          ..lineTo(crown.dx + 8, crown.dy - 7)
          ..lineTo(crown.dx + 22, crown.dy - 17)
          ..lineTo(crown.dx + 19, crown.dy + 2)
          ..close();
        canvas.drawPath(c, Paint()..color = const Color(0xFFFACC15));
        canvas.drawPath(c, _ink());
        canvas.drawCircle(
          crown + const Offset(0, -6),
          3.5,
          Paint()..color = const Color(0xFFF43F5E),
        );

      case PetHat.sprout:
        canvas.save();
        canvas.translate(crown.dx, crown.dy);
        canvas.rotate(breath * 0.08);
        canvas.drawPath(
          Path()
            ..moveTo(0, 0)
            ..quadraticBezierTo(-2, -12, 0, -20),
          _ink(2.8),
        );
        for (final side in [-1.0, 1.0]) {
          canvas.save();
          canvas.translate(side * 1, -18);
          canvas.rotate(side * 0.55);
          final leaf = Rect.fromCenter(
            center: Offset(side * 8, -2),
            width: 17,
            height: 10,
          );
          canvas.drawOval(leaf, Paint()..color = const Color(0xFF4ADE80));
          canvas.drawOval(leaf, _ink(2.2));
          canvas.restore();
        }
        canvas.restore();

      case PetHat.beret:
        canvas.save();
        canvas.translate(crown.dx + 4, crown.dy - 4);
        canvas.rotate(0.14);
        final dome = Path()
          ..moveTo(-27, 4)
          ..cubicTo(-32, -16, 26, -20, 29, 0)
          ..quadraticBezierTo(4, 9, -27, 4)
          ..close();
        canvas.drawPath(dome, Paint()..color = const Color(0xFFA855F7));
        canvas.drawPath(dome, _ink());
        canvas.drawLine(
          const Offset(2, -12),
          const Offset(4, -19),
          _ink(2.6),
        );
        canvas.restore();
    }
  }

  void _drawPaws(
    Canvas canvas,
    Offset bodyCenter,
    PetPalette colors,
    double waveBounce, {
    double pawWaveLift = 0.0,
    double pawWaveAngle = 0.0,
  }) {
    final lift = reaction == PetReaction.petting ? (waveBounce * 0.35).abs() : 0.0;
    for (final side in [-1.0, 1.0]) {
      final rightPawExtraLift = side > 0 ? pawWaveLift : 0.0;
      final pawCenter =
          bodyCenter + Offset(side * 22, 24 - (side > 0 ? lift : 0) - rightPawExtraLift);
      final pawRect = Rect.fromCenter(center: pawCenter, width: 19, height: 13);
      final isWavingRightPaw = side > 0 && pawWaveLift > 0.5;
      if (isWavingRightPaw) {
        canvas.save();
        canvas.translate(pawCenter.dx, pawCenter.dy);
        canvas.rotate(pawWaveAngle);
        canvas.translate(-pawCenter.dx, -pawCenter.dy);
      }
      canvas.drawOval(pawRect, Paint()..color = colors.accent);
      // Tiny cute pink toe-bean dot.
      canvas.drawCircle(
        pawCenter + const Offset(0, 1),
        3,
        Paint()..color = colors.earInner.withValues(alpha: 0.7),
      );
      canvas.drawOval(pawRect, _ink(2.2));
      if (isWavingRightPaw) {
        canvas.restore();
      }
    }
  }

  void _drawParticles(Canvas canvas) {
    for (final p in particles) {
      final alpha = p.life.clamp(0.0, 1.0);
      final paint = Paint()..color = p.color.withValues(alpha: alpha);
      final center = Offset(p.x, p.y);
      switch (p.kind) {
        case ParticleKind.crumb:
          canvas.drawCircle(center, p.size, paint);
          canvas.drawCircle(
            center,
            p.size,
            Paint()
              ..color = _inkColor.withValues(alpha: alpha * 0.7)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.4,
          );
        case ParticleKind.heart:
          final heart = _heartPath(center, p.size * 0.55);
          canvas.drawPath(heart, paint);
          canvas.drawPath(
            heart,
            Paint()
              ..color = Colors.white.withValues(alpha: alpha * 0.7)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.3,
          );
        case ParticleKind.sparkle:
          _drawFourPointStar(canvas, center, p.size * 0.55, p.color.withValues(alpha: alpha));
        case ParticleKind.zzz:
          final tp = TextPainter(
            text: TextSpan(
              text: 'Z',
              style: TextStyle(
                fontSize: p.size,
                fontWeight: FontWeight.w900,
                color: p.color.withValues(alpha: alpha),
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          tp.paint(canvas, Offset(p.x - tp.width / 2, p.y - tp.height / 2));
      }
    }
  }

  Path _heartPath(Offset c, double r) {
    return Path()
      ..moveTo(c.dx, c.dy + r * 0.85)
      ..cubicTo(
        c.dx - r * 1.4,
        c.dy + r * 0.05,
        c.dx - r * 1.15,
        c.dy - r * 1.05,
        c.dx,
        c.dy - r * 0.3,
      )
      ..cubicTo(
        c.dx + r * 1.15,
        c.dy - r * 1.05,
        c.dx + r * 1.4,
        c.dy + r * 0.05,
        c.dx,
        c.dy + r * 0.85,
      )
      ..close();
  }

  Path _fivePointStarPath(Offset center, double outerR, double innerR) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outerR : innerR;
      final a = -math.pi / 2 + i * (math.pi / 5);
      final pt = center + Offset(math.cos(a) * r, math.sin(a) * r);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant PetCartoonPainter oldDelegate) {
    return oldDelegate.idleAnimation != idleAnimation ||
        oldDelegate.actionAnimation != actionAnimation ||
        oldDelegate.idleActionAnimation != idleActionAnimation ||
        oldDelegate.readIdleAction != readIdleAction ||
        oldDelegate.idleT != idleT ||
        oldDelegate.actionT != actionT ||
        oldDelegate.idleAction != idleAction ||
        oldDelegate.idleActionT != idleActionT ||
        oldDelegate.isNapping != isNapping ||
        oldDelegate.reaction != reaction ||
        oldDelegate.species != species ||
        oldDelegate.colorTheme != colorTheme ||
        oldDelegate.hat != hat ||
        oldDelegate.glasses != glasses ||
        oldDelegate.neckAccessory != neckAccessory ||
        oldDelegate.backdrop != backdrop ||
        oldDelegate.isTreatHovering != isTreatHovering ||
        oldDelegate.flareMode != flareMode ||
        oldDelegate.happiness != happiness ||
        oldDelegate.lookOffset != lookOffset ||
        oldDelegate.tiltY != tiltY ||
        particles.isNotEmpty ||
        oldDelegate.particles.isNotEmpty;
  }
}
