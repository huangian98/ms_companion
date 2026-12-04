import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import 'companion_logic.dart';
import 'pet_cartoon_painter.dart';

/// Opens a live-preview modal studio for customizing the virtual companion's
/// name, species, coat palette, headwear, eyewear, neckwear, and scene.
Future<void> showPetCustomizeSheet(
  BuildContext context,
  WidgetRef ref,
  CompanionProfile current,
) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    constraints: kFoldableSheetConstraints,
    builder: (ctx) => _PetCustomizeSheet(
      ref: ref,
      current: current,
    ),
  );
}

class _PetCustomizeSheet extends StatefulWidget {
  const _PetCustomizeSheet({
    required this.ref,
    required this.current,
  });

  final WidgetRef ref;
  final CompanionProfile current;

  @override
  State<_PetCustomizeSheet> createState() => _PetCustomizeSheetState();
}

class _PetCustomizeSheetState extends State<_PetCustomizeSheet>
    with TickerProviderStateMixin {
  late final TextEditingController _nameCtrl;
  late final AnimationController _idleController;
  late final AnimationController _actionController;
  final _rng = math.Random();
  final List<PetParticle> _particles = [];

  late CompanionSpecies _species;
  late PetColorTheme _colorTheme;
  late PetHat _hat;
  late PetGlasses _glasses;
  late PetNeckAccessory _neckAccessory;
  late PetBackdrop _backdrop;
  PetReaction _reaction = PetReaction.idle;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.current.petName);
    _species = CompanionSpecies.fromId(widget.current.petSpecies);
    _colorTheme = PetColorTheme.fromId(widget.current.petColor);
    _hat = PetHat.fromId(widget.current.petHat);
    _glasses = PetGlasses.fromId(widget.current.petGlasses);
    _neckAccessory = PetNeckAccessory.fromId(widget.current.petAccessory);
    _backdrop = PetBackdrop.fromId(widget.current.petBackdrop);

    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )
      ..addListener(_tickParticles)
      ..repeat();

    _actionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _reaction = PetReaction.idle);
        }
      });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _idleController.removeListener(_tickParticles);
    _idleController.dispose();
    _actionController.dispose();
    super.dispose();
  }

  void _tickParticles() {
    if (_particles.isEmpty) return;
    setState(() {
      for (final p in _particles) {
        p.x += p.vx;
        p.y += p.vy;
        p.vy -= 0.04;
        p.life -= 0.025;
      }
      _particles.removeWhere((p) => p.life <= 0);
    });
  }

  void _triggerPreviewBounce() {
    setState(() => _reaction = PetReaction.petting);
    for (var i = 0; i < 6; i++) {
      _particles.add(
        PetParticle(
          x: 150 + (_rng.nextDouble() - 0.5) * 60,
          y: 95 + (_rng.nextDouble() - 0.5) * 30,
          vx: (_rng.nextDouble() - 0.5) * 1.4,
          vy: -0.9 - _rng.nextDouble() * 1.2,
          life: 1.0,
          kind: i.isEven ? ParticleKind.heart : ParticleKind.sparkle,
          color: i.isEven ? const Color(0xFFF43F5E) : const Color(0xFFFBBF24),
          size: 15,
        ),
      );
    }
    _actionController.forward(from: 0);
  }

  void _randomize() {
    setState(() {
      _species =
          CompanionSpecies.values[_rng.nextInt(CompanionSpecies.values.length)];
      _colorTheme =
          PetColorTheme.values[_rng.nextInt(PetColorTheme.values.length)];
      _hat = PetHat.values[_rng.nextInt(PetHat.values.length)];
      _glasses = PetGlasses.values[_rng.nextInt(PetGlasses.values.length)];
      _neckAccessory =
          PetNeckAccessory.values[_rng.nextInt(PetNeckAccessory.values.length)];
      _backdrop =
          PetBackdrop.values[_rng.nextInt(PetBackdrop.values.length)];
    });
    _triggerPreviewBounce();
  }

  Future<void> _save() async {
    final nextName = _nameCtrl.text.trim();
    if (nextName.isEmpty) return;
    await widget.ref.read(databaseProvider).updateCompanionProfile(
          CompanionProfilesCompanion(
            petName: Value(nextName),
            petSpecies: Value(_species.id),
            petColor: Value(_colorTheme.id),
            petHat: Value(_hat.id),
            petGlasses: Value(_glasses.id),
            petAccessory: Value(_neckAccessory.id),
            petBackdrop: Value(_backdrop.id),
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.88,
        minChildSize: 0.55,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Customize Companion',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _randomize,
                    icon: const Icon(Icons.shuffle),
                    label: const Text('Randomize'),
                  ),
                  const SizedBox(width: 4),
                  FilledButton(
                    onPressed: _save,
                    child: const Text('Save'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: _triggerPreviewBounce,
                child: Container(
                  height: 185,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: scheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(19),
                    child: LayoutBuilder(
                      builder: (context, constraints) => AnimatedBuilder(
                        animation: Listenable.merge(
                          [_idleController, _actionController],
                        ),
                        builder: (context, _) => CustomPaint(
                          size: Size(constraints.maxWidth, 185),
                          painter: PetCartoonPainter(
                            species: _species,
                            colorTheme: _colorTheme,
                            hat: _hat,
                            glasses: _glasses,
                            neckAccessory: _neckAccessory,
                            backdrop: _backdrop,
                            idleT: _idleController.value,
                            actionT: _actionController.value,
                            reaction: _reaction,
                            isTreatHovering: false,
                            flareMode: widget.current.flareCareActive,
                            happiness: widget.current.happiness,
                            lookOffset: Offset.zero,
                            tiltY: 0,
                            particles: _particles,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: [
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Pet Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Species', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: CompanionSpecies.values.map((s) {
                      return ChoiceChip(
                        label: Text('${s.emoji} ${s.displayName}'),
                        selected: _species == s,
                        onSelected: (_) {
                          setState(() => _species = s);
                          _triggerPreviewBounce();
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Coat Color', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: PetColorTheme.values.map((c) {
                      final palette = petPaletteFor(_species, c);
                      final selected = _colorTheme == c;
                      return Tooltip(
                        message: c.displayName,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(24),
                          onTap: () {
                            setState(() => _colorTheme = c);
                            _triggerPreviewBounce();
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: palette.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: selected
                                        ? scheme.primary
                                        : const Color(0xFF332233),
                                    width: selected ? 3.2 : 1.8,
                                  ),
                                ),
                                child: selected
                                    ? const Icon(
                                        Icons.check,
                                        size: 20,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                c.displayName.split(' ').last,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Headwear', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PetHat.values.map((h) {
                      return ChoiceChip(
                        label: Text(h.displayName),
                        selected: _hat == h,
                        onSelected: (_) => setState(() => _hat = h),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Eyewear', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PetGlasses.values.map((g) {
                      return ChoiceChip(
                        label: Text(g.displayName),
                        selected: _glasses == g,
                        onSelected: (_) => setState(() => _glasses = g),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Neckwear', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PetNeckAccessory.values.map((n) {
                      return ChoiceChip(
                        label: Text(n.displayName),
                        selected: _neckAccessory == n,
                        onSelected: (_) => setState(() => _neckAccessory = n),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sanctuary Scene',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PetBackdrop.values.map((b) {
                      return ChoiceChip(
                        label: Text(b.displayName),
                        selected: _backdrop == b,
                        onSelected: (_) => setState(() => _backdrop = b),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
