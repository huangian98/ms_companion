import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'companion_logic.dart';
import 'pet_cartoon_painter.dart';
import 'pet_dialogue_bank.dart';

/// Interactive 2.5D cartoon virtual pet stage supporting stroking, tapping, and drag-to-feed.
class InteractivePetStage extends StatefulWidget {
  const InteractivePetStage({
    super.key,
    required this.species,
    this.colorTheme = PetColorTheme.classic,
    this.hat = PetHat.none,
    this.glasses = PetGlasses.none,
    this.neckAccessory = PetNeckAccessory.none,
    this.backdrop = PetBackdrop.meadow,
    required this.petName,
    required this.happiness,
    required this.treats,
    required this.flareMode,
    this.heatWarning = false,
    this.lowSpoon = false,
    this.lowSleepOrMorning = false,
    this.dailyPetXpRemaining = CompanionLogic.dailyPetXpCap,
    this.stageHeight = 240.0,
    this.showTreatBar = true,
    this.canFeed = true,
    this.feedCooldownMinutes = 0,
    this.random,
    required this.onPet,
    required this.onFeed,
    required this.onRest,
  });

  final CompanionSpecies species;
  final PetColorTheme colorTheme;
  final PetHat hat;
  final PetGlasses glasses;
  final PetNeckAccessory neckAccessory;
  final PetBackdrop backdrop;
  final String petName;
  final int happiness;
  final int treats;
  final bool flareMode;
  final bool heatWarning;
  final bool lowSpoon;
  final bool lowSleepOrMorning;
  final int dailyPetXpRemaining;
  final double stageHeight;
  final bool showTreatBar;
  final bool canFeed;
  final int feedCooldownMinutes;
  final math.Random? random;
  final VoidCallback onPet;
  final VoidCallback onFeed;
  final VoidCallback onRest;

  @override
  State<InteractivePetStage> createState() => InteractivePetStageState();
}

class InteractivePetStageState extends State<InteractivePetStage>
    with TickerProviderStateMixin {
  late final AnimationController _idleController;
  late final AnimationController _actionController;
  late final AnimationController _idleActionController;
  late final Listenable _stageAnimation;
  late final math.Random _rng;
  final List<PetParticle> _particles = [];
  Timer? _idleSchedulerTimer;

  PetReaction _reaction = PetReaction.idle;
  PetIdleAction _idleAction = PetIdleAction.none;
  PetIdleAction _lastIdleAction = PetIdleAction.none;
  bool _isDragging = false;
  bool _isTreatHovering = false;
  double _tiltX = 0.0;
  double _tiltY = 0.0;
  Offset _lookOffset = Offset.zero;
  double _strokeAccum = 0.0;
  bool _awardedThisStroke = false;
  String? _speechBubble;
  int _messageIndex = 0;
  int _encourageBubbleIndex = 0;
  late PetDialogueLine _activeLine;

  static const _encourageBubbles = [
    'You got this!',
    'Pace gently!',
    'Small wins count!',
    'Proud of you!',
    'Here with you!',
  ];

  @override
  void initState() {
    super.initState();
    _rng = widget.random ?? math.Random();
    _activeLine = _nextEncouragement('general');
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )
      ..addListener(_tickParticles)
      ..repeat();

    _actionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() {
            _reaction = PetReaction.idle;
            _speechBubble = null;
          });
          _scheduleNextIdleAction();
        }
      });

    _idleActionController = AnimationController(
      vsync: this,
      duration: PetIdlePose.durationFor(PetIdleAction.none),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          _idleAction = PetIdleAction.none;
          _scheduleNextIdleAction();
        }
      });

    _stageAnimation = Listenable.merge(
      [_idleController, _actionController, _idleActionController],
    );
    _scheduleNextIdleAction();
  }

  @override
  void dispose() {
    _idleSchedulerTimer?.cancel();
    _idleController.removeListener(_tickParticles);
    _idleController.dispose();
    _actionController.dispose();
    _idleActionController.dispose();
    super.dispose();
  }

  void _scheduleNextIdleAction() {
    _idleSchedulerTimer?.cancel();
    if (!mounted) return;
    final delayMs = 3000 + _rng.nextInt(2600);
    _idleSchedulerTimer = Timer(
      Duration(milliseconds: delayMs),
      _triggerIdleAction,
    );
  }

  void _triggerIdleAction() {
    if (!mounted) return;
    if (_reaction != PetReaction.idle || _isTreatHovering || _isDragging) {
      _scheduleNextIdleAction();
      return;
    }

    final next = PetIdlePose.pickNextAction(
      rng: _rng,
      previous: _lastIdleAction,
      isNapping: !widget.canFeed,
      flareMode: widget.flareMode,
      lowSpoon: widget.lowSpoon,
      lowSleepOrMorning: widget.lowSleepOrMorning,
    );
    _idleAction = next;
    _lastIdleAction = next;
    _idleActionController.duration = PetIdlePose.durationFor(next);

    if (next == PetIdleAction.happyHop) {
      _spawnParticles(
        ParticleKind.sparkle,
        Offset(150, widget.stageHeight * 0.34),
        2,
      );
    } else if (next == PetIdleAction.cozyYawn &&
        (!widget.canFeed || widget.flareMode || widget.lowSpoon)) {
      _spawnParticles(
        ParticleKind.zzz,
        Offset(172, widget.stageHeight * 0.36),
        1,
      );
    }

    _idleActionController.forward(from: 0);
  }

  void _cancelIdleAction() {
    _idleSchedulerTimer?.cancel();
    if (_idleAction != PetIdleAction.none || _idleActionController.isAnimating) {
      _idleAction = PetIdleAction.none;
      _idleActionController.stop();
      _idleActionController.reset();
    }
  }

  void _tickParticles() {
    if (_particles.isEmpty) return;
    // _idleController ticks every frame and already drives the canvas AnimatedBuilder.
    for (final p in _particles) {
      p.x += p.vx;
      p.y += p.vy;
      p.vy -= 0.04;
      p.life -= 0.022;
    }
    _particles.removeWhere((p) => p.life <= 0);
  }

  void _spawnParticles(ParticleKind kind, Offset origin, int count) {
    for (var i = 0; i < count; i++) {
      final color = switch (kind) {
        ParticleKind.heart => const Color(0xFFF43F5E),
        ParticleKind.sparkle => const Color(0xFFFBBF24),
        ParticleKind.crumb => const Color(0xFFD97706),
        ParticleKind.zzz => const Color(0xFF93C5FD),
      };
      _particles.add(
        PetParticle(
          x: origin.dx + (_rng.nextDouble() - 0.5) * 44,
          y: origin.dy + (_rng.nextDouble() - 0.5) * 24,
          vx: (_rng.nextDouble() - 0.5) * 1.4,
          vy: -0.9 - _rng.nextDouble() * 1.3,
          life: 1.0,
          kind: kind,
          color: color,
          size: kind == ParticleKind.crumb ? 5 : 14 + _rng.nextDouble() * 6,
        ),
      );
    }
  }

  PetDialogueLine _nextEncouragement(String trigger) {
    final line = CompanionLogic.encouragementLineFor(
      flareMode: widget.flareMode,
      heatWarning: widget.heatWarning,
      lowSpoon: widget.lowSpoon,
      lowSleepOrMorning: widget.lowSleepOrMorning,
      species: widget.species,
      trigger: trigger,
      index: _messageIndex,
    );
    _messageIndex++;
    return line;
  }

  /// Plays the happy petting animation (also callable from parent buttons).
  void playPetAnimation({Offset? origin}) {
    _cancelIdleAction();
    final earnedXp = widget.dailyPetXpRemaining > 0;
    final defaultOrigin = Offset(150, widget.stageHeight * 0.44);
    setState(() {
      _reaction = PetReaction.petting;
      _speechBubble = earnedXp
          ? 'So cozy! +${CompanionLogic.petXpPerAction} XP'
          : 'So cozy! (Daily pet XP full)';
      if (CompanionLogic.shouldChangeMessageOnPet(_rng)) {
        _activeLine = _nextEncouragement('pet');
      }
    });
    _spawnParticles(
      ParticleKind.heart,
      origin ?? defaultOrigin,
      5,
    );
    _spawnParticles(
      ParticleKind.sparkle,
      origin ?? Offset(150, widget.stageHeight * 0.4),
      3,
    );
    _actionController.forward(from: 0);
  }

  /// Plays the treat-eating animation (also callable from parent buttons).
  void playFeedAnimation() {
    _cancelIdleAction();
    setState(() {
      _reaction = PetReaction.eating;
      _isTreatHovering = false;
      _speechBubble = 'Yum! +10 XP';
      _activeLine = _nextEncouragement('feed');
    });
    _spawnParticles(
      ParticleKind.crumb,
      Offset(150, widget.stageHeight * 0.54),
      6,
    );
    _spawnParticles(
      ParticleKind.heart,
      Offset(150, widget.stageHeight * 0.4),
      4,
    );
    _actionController.forward(from: 0);
  }

  /// Plays the calm rest animation (also callable from parent buttons).
  void playRestAnimation() {
    _cancelIdleAction();
    setState(() {
      _reaction = PetReaction.resting;
      _speechBubble = 'Cozy sleep... +${CompanionLogic.cozySleepXp} XP';
      _activeLine = _nextEncouragement('rest');
    });
    _spawnParticles(
      ParticleKind.zzz,
      Offset(175, widget.stageHeight * 0.35),
      3,
    );
    _actionController.forward(from: 0);
  }

  /// Plays a cheerful sparkle animation with a fresh motivational message.
  void playEncourageAnimation() {
    _cancelIdleAction();
    setState(() {
      _reaction = PetReaction.petting;
      _speechBubble =
          _encourageBubbles[_encourageBubbleIndex % _encourageBubbles.length];
      _encourageBubbleIndex++;
      _activeLine = _nextEncouragement('general');
    });
    _spawnParticles(ParticleKind.sparkle, const Offset(150, 100), 6);
    _actionController.forward(from: 0);
  }

  void _handlePetTrigger(Offset localPosition) {
    playPetAnimation(origin: localPosition);
    widget.onPet();
  }

  void _handleDragUpdate(DragUpdateDetails details, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final dx = ((details.localPosition.dx - cx) / cx).clamp(-1.0, 1.0);
    final dy = ((details.localPosition.dy - cy) / cy).clamp(-1.0, 1.0);

    _strokeAccum += details.delta.distance;
    setState(() {
      _tiltY = dx * 0.28;
      _tiltX = -dy * 0.22;
      _lookOffset = Offset(dx * 3.5, dy * 2.5);
    });

    if (_rng.nextDouble() < 0.25) {
      _spawnParticles(ParticleKind.sparkle, details.localPosition, 1);
    }
    if (_strokeAccum > 55 && !_awardedThisStroke) {
      _awardedThisStroke = true;
      _handlePetTrigger(details.localPosition);
    }
  }

  void _handleDragEnd() {
    _isDragging = false;
    _strokeAccum = 0;
    _awardedThisStroke = false;
    setState(() {
      _tiltX = 0;
      _tiltY = 0;
      _lookOffset = Offset.zero;
    });
    if (_reaction == PetReaction.idle) {
      _scheduleNextIdleAction();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasTreats = widget.treats > 0;
    final canDragFeed = hasTreats && widget.canFeed;
    final isCompact = widget.stageHeight < 210;
    final gap = isCompact ? 6.0 : 10.0;

    return Column(
      children: [
        DragTarget<String>(
          onWillAcceptWithDetails: (details) {
            if (widget.canFeed && details.data == 'treat') {
              _cancelIdleAction();
              setState(() => _isTreatHovering = true);
              return true;
            }
            return false;
          },
          onLeave: (_) {
            setState(() => _isTreatHovering = false);
            if (_reaction == PetReaction.idle) {
              _scheduleNextIdleAction();
            }
          },
          onAcceptWithDetails: (_) {
            if (!widget.canFeed) return;
            playFeedAnimation();
            widget.onFeed();
          },
          builder: (context, candidateData, rejectedData) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = widget.stageHeight;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (details) => _handlePetTrigger(details.localPosition),
                  onPanStart: (_) {
                    _isDragging = true;
                    _cancelIdleAction();
                    _strokeAccum = 0;
                    _awardedThisStroke = false;
                  },
                  onPanUpdate: (d) =>
                      _handleDragUpdate(d, Size(width, height)),
                  onPanEnd: (_) => _handleDragEnd(),
                  onPanCancel: _handleDragEnd,
                  child: Container(
                    height: height,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: widget.flareMode
                            ? [
                                const Color(0xFF1E293B),
                                const Color(0xFF0F172A),
                              ]
                            : [
                                scheme.primaryContainer.withValues(alpha: 0.65),
                                scheme.surface,
                              ],
                      ),
                      border: Border.all(
                        color: _isTreatHovering
                            ? scheme.secondary
                            : scheme.outlineVariant.withValues(alpha: 0.45),
                        width: _isTreatHovering ? 2.5 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(19),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          RepaintBoundary(
                            child: AnimatedBuilder(
                              animation: _stageAnimation,
                              builder: (context, _) {
                                return Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.002)
                                    ..rotateX(_tiltX)
                                    ..rotateY(_tiltY),
                                  child: CustomPaint(
                                    size: Size(width, height),
                                    painter: PetCartoonPainter(
                                      species: widget.species,
                                      colorTheme: widget.colorTheme,
                                      hat: widget.hat,
                                      glasses: widget.glasses,
                                      neckAccessory: widget.neckAccessory,
                                      backdrop: widget.backdrop,
                                      idleT: _idleController.value,
                                      actionT: _actionController.value,
                                      idleAction: _idleAction,
                                      idleActionT: _idleActionController.value,
                                      isNapping: !widget.canFeed,
                                      reaction: _reaction,
                                      isTreatHovering: _isTreatHovering,
                                      flareMode: widget.flareMode,
                                      happiness: widget.happiness,
                                      lookOffset: _lookOffset,
                                      tiltY: _tiltY,
                                      particles: _particles,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.surface.withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _isTreatHovering
                                    ? 'Drop treat to feed ${widget.petName}!'
                                    : !widget.canFeed
                                        ? '${widget.petName} is napping (${widget.feedCooldownMinutes}m) • tap to pat'
                                        : 'Tap or stroke ${widget.petName} to pet',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ),
                          ),
                          if (_speechBubble != null)
                            Positioned(
                              top: 10,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  _speechBubble!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: scheme.onSecondaryContainer,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
        SizedBox(height: gap),
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: playEncourageAnimation,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 12 : 14,
              vertical: isCompact ? 8 : 10,
            ),
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  size: 18,
                  color: scheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.petName}: "${_activeLine.text}"',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_activeLine.topic} • ${_activeLine.citation}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.refresh,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        if (widget.showTreatBar) ...[
          SizedBox(height: gap),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: isCompact ? 6 : 8,
            ),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                if (canDragFeed)
                  Draggable<String>(
                    data: 'treat',
                    feedback: Material(
                      color: Colors.transparent,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: scheme.secondaryContainer,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(blurRadius: 8, color: Colors.black26),
                          ],
                        ),
                        child: const Text('🍪', style: TextStyle(fontSize: 28)),
                      ),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.35,
                      child: _TreatChip(treats: widget.treats),
                    ),
                    child: _TreatChip(treats: widget.treats),
                  )
                else
                  _TreatChip(treats: widget.treats),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    !widget.canFeed
                        ? '${widget.petName} is napping — feeding unlocks in ${widget.feedCooldownMinutes}m.'
                        : hasTreats
                            ? 'Drag a cookie onto ${widget.petName} to feed!'
                            : 'Log self-care or complete a Side Quest to earn treats.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _TreatChip extends StatelessWidget {
  const _TreatChip({required this.treats});

  final int treats;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Text('🍪', style: TextStyle(fontSize: 16)),
      label: Text('$treats Treat(s)'),
    );
  }
}

