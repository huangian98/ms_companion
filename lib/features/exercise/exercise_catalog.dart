import '../../core/database/app_database.dart';

class ExerciseStep {
  const ExerciseStep({
    required this.title,
    required this.instruction,
    required this.seatedModification,
    required this.durationSeconds,
    this.restSeconds = 15,
  });

  final String title;
  final String instruction;
  final String seatedModification;
  final int durationSeconds;
  final int restSeconds;
}

class ExerciseRoutine {
  const ExerciseRoutine({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.isSeatedFriendly,
    required this.isCoolingFriendly,
    required this.estimatedSpoons,
    required this.steps,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final bool isSeatedFriendly;
  final bool isCoolingFriendly;
  final int estimatedSpoons;
  final List<ExerciseStep> steps;

  int get totalMinutes {
    final totalSecs = steps.fold<int>(
      0,
      (sum, s) => sum + s.durationSeconds + s.restSeconds,
    );
    return (totalSecs / 60).ceil().clamp(1, 120);
  }
}

const List<ExerciseRoutine> curatedMsRoutines = [
  ExerciseRoutine(
    id: 'cooling_breathwork',
    title: 'Cooling Breathwork & Neck Release',
    category: 'breathwork',
    description:
        'Low-exertion parasympathetic breathing and gentle upper-body release ideal for warm or high-fatigue days.',
    isSeatedFriendly: true,
    isCoolingFriendly: true,
    estimatedSpoons: 1,
    steps: [
      ExerciseStep(
        title: '4-6 Cooling Breath',
        instruction:
            'Inhale slowly through the nose for 4 seconds, exhale smoothly through pursed lips for 6 seconds.',
        seatedModification: 'Support your back against a chair or lie propped up.',
        durationSeconds: 90,
        restSeconds: 15,
      ),
      ExerciseStep(
        title: 'Gentle Neck Tilts',
        instruction:
            'Slowly tilt your right ear toward your right shoulder, hold softly, then switch sides without forcing.',
        seatedModification: 'Keep shoulders relaxed down and hands resting in your lap.',
        durationSeconds: 60,
        restSeconds: 15,
      ),
      ExerciseStep(
        title: 'Shoulder Rolls',
        instruction:
            'Roll both shoulders forward in slow circles, then backward to ease upper-back tension.',
        seatedModification: 'Perform seated with feet flat on the floor.',
        durationSeconds: 60,
        restSeconds: 0,
      ),
    ],
  ),
  ExerciseRoutine(
    id: 'seated_spasticity_stretch',
    title: 'Seated Spasticity & Mobility Stretch',
    category: 'stretching',
    description:
        'Targeted gentle stretches to ease leg tightness, ankle stiffness, and spasticity while seated.',
    isSeatedFriendly: true,
    isCoolingFriendly: true,
    estimatedSpoons: 1,
    steps: [
      ExerciseStep(
        title: 'Ankle Pumps & Circles',
        instruction:
            'Extend one heel slightly forward and flex toes up and down slowly, then circle the ankle.',
        seatedModification: 'Stay fully seated; hold chair edge for comfort.',
        durationSeconds: 75,
        restSeconds: 15,
      ),
      ExerciseStep(
        title: 'Seated Hamstring Reach',
        instruction:
            'Rest one heel on the floor with knee soft and hinge slightly forward from the hips until a mild stretch.',
        seatedModification: 'Use a towel or strap around the foot if leaning feels tiring.',
        durationSeconds: 75,
        restSeconds: 15,
      ),
      ExerciseStep(
        title: 'Wrist & Finger Openers',
        instruction:
            'Gently spread fingers wide, hold 3 seconds, then relax and rotate wrists slowly.',
        seatedModification: 'Rest forearms on armrests or a pillow.',
        durationSeconds: 60,
        restSeconds: 15,
      ),
      ExerciseStep(
        title: 'Seated Spinal Twist',
        instruction:
            'Place opposite hand gently on outer thigh and turn chest slowly to look sideways; switch sides halfway.',
        seatedModification: 'Keep twist small and pain-free; breathe steadily.',
        durationSeconds: 75,
        restSeconds: 0,
      ),
    ],
  ),
  ExerciseRoutine(
    id: 'chair_strength_posture',
    title: 'Chair Strength & Posture',
    category: 'seated',
    description:
        'Controlled low-impact strength movements from a sturdy chair to support everyday transfers and posture.',
    isSeatedFriendly: true,
    isCoolingFriendly: false,
    estimatedSpoons: 2,
    steps: [
      ExerciseStep(
        title: 'Seated Marching',
        instruction:
            'Alternate lifting one knee a few inches off the chair with steady breathing.',
        seatedModification: 'Lift only as high as comfortable or tap heels forward instead.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Scapular Squeezes',
        instruction:
            'Draw shoulder blades gently back and together, hold 3 seconds, then release.',
        seatedModification: 'Keep elbows tucked by your sides.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Seated Knee Extensions',
        instruction:
            'Slowly straighten one lower leg until comfortable, pause 2 seconds, lower slowly, and alternate.',
        seatedModification: 'Reduce range of motion if knee or quad fatigues.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Cool-Down Belly Breathing',
        instruction:
            'Rest hands on your abdomen and take slow, unhurried breaths to lower heart rate.',
        seatedModification: 'Sip cool water while resting.',
        durationSeconds: 60,
        restSeconds: 0,
      ),
    ],
  ),
  ExerciseRoutine(
    id: 'gentle_balance_core',
    title: 'Gentle Balance & Core Stability',
    category: 'balance',
    description:
        'Supported standing or seated core awareness exercises next to a sturdy counter or chair.',
    isSeatedFriendly: false,
    isCoolingFriendly: false,
    estimatedSpoons: 2,
    steps: [
      ExerciseStep(
        title: 'Supported Weight Shifts',
        instruction:
            'Hold a sturdy counter/chair and slowly shift weight side-to-side with tall posture.',
        seatedModification: 'Seated side-to-side pelvic weight shifts on a firm chair.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Heel-Toe Stance Hold',
        instruction:
            'With hands lightly on support, place one foot slightly ahead of the other and hold steady; switch halfway.',
        seatedModification: 'Seated alternating heel-toe taps.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Supported Calf Raises',
        instruction:
            'Holding support, rise gently onto the balls of your feet and lower with control.',
        seatedModification: 'Seated calf raises with feet on the floor.',
        durationSeconds: 90,
        restSeconds: 20,
      ),
      ExerciseStep(
        title: 'Seated Core Bracing & Rest',
        instruction:
            'Sit tall, gently engage lower abdominals for 4 seconds while breathing, then fully relax.',
        seatedModification: 'Support lower back with a cushion.',
        durationSeconds: 60,
        restSeconds: 0,
      ),
    ],
  ),
  ExerciseRoutine(
    id: 'mbct_body_scan_pain',
    title: 'MBCT Body Scan for Pain & Spasticity',
    category: 'mindfulness',
    description:
        'Audio-free mindfulness-based cognitive therapy (MBCT) scan to soften pain guarding, nervous tension, and spasticity discomfort.',
    isSeatedFriendly: true,
    isCoolingFriendly: true,
    estimatedSpoons: 0,
    steps: [
      ExerciseStep(
        title: 'Grounding & Breath Anchor',
        instruction:
            'Feel the weight of your body supported by your chair or bed. Notice the quiet rhythm of each exhale without trying to fix anything.',
        seatedModification: 'Keep eyes open on a soft focal point or gently closed.',
        durationSeconds: 75,
        restSeconds: 10,
      ),
      ExerciseStep(
        title: 'Upper Body Softening',
        instruction:
            'Bring curious awareness to your jaw, neck, and shoulders. Notice tightness as sensation rather than a threat, letting muscles drape slightly heavier.',
        seatedModification: 'Rest hands palm-up or palm-down in your lap.',
        durationSeconds: 75,
        restSeconds: 10,
      ),
      ExerciseStep(
        title: 'Sensation Without Judgment',
        instruction:
            'Observe any tingling, ache, or heaviness in your legs or hands like weather passing across a wide sky — unpleasant, yet separate from your whole self.',
        seatedModification: 'Adjust posture or support legs with a pillow whenever needed.',
        durationSeconds: 90,
        restSeconds: 10,
      ),
      ExerciseStep(
        title: 'Self-Compassion Closing',
        instruction:
            'Offer yourself one steady, kind phrase: "This moment is hard, and I can meet my body gently." Return slowly to the room.',
        seatedModification: 'Sip cool water afterward.',
        durationSeconds: 60,
        restSeconds: 0,
      ),
    ],
  ),
  ExerciseRoutine(
    id: 'mbct_flare_grounding',
    title: 'Mindful Stress & Flare Grounding',
    category: 'mindfulness',
    description:
        'Zero-spoon ACT/MBCT distress reset for anxious spirals, pain spikes, or cognitive overload.',
    isSeatedFriendly: true,
    isCoolingFriendly: true,
    estimatedSpoons: 0,
    steps: [
      ExerciseStep(
        title: '5-4-3-2-1 Sensory Anchor',
        instruction:
            'Silently name 5 neutral sights, 4 physical touch points supporting you, 3 soft sounds, 2 calm breaths, and 1 kind intention.',
        seatedModification: 'Zero movement required — stay comfortably seated or lying down.',
        durationSeconds: 90,
        restSeconds: 10,
      ),
      ExerciseStep(
        title: 'Unhooking From Racing Thoughts',
        instruction:
            'Notice worried predictions as passing thoughts ("I notice my mind is predicting..."), then gently return focus to your chest rising and falling.',
        seatedModification: 'Place one hand softly over your chest or abdomen.',
        durationSeconds: 75,
        restSeconds: 10,
      ),
      ExerciseStep(
        title: 'Gentle Pacing Reset',
        instruction:
            'Let go of urgency for the next hour and choose just one tiny, nourishing next step — even if that step is rest.',
        seatedModification: 'Stretch fingers and breathe slowly.',
        durationSeconds: 60,
        restSeconds: 0,
      ),
    ],
  ),
];

class ExerciseLogic {
  static List<ExerciseRoutine> movementRoutines(
    List<ExerciseRoutine> all,
  ) =>
      all.where((r) => r.category != 'mindfulness').toList();

  static List<ExerciseRoutine> mindfulnessRoutines(
    List<ExerciseRoutine> all,
  ) =>
      all.where((r) => r.category == 'mindfulness').toList();
  /// Sums active minutes logged in the last 7 days (inclusive of today).
  static int weeklyActiveMinutes(List<ExerciseLog> logs, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    final cutoff = ref.subtract(const Duration(days: 7));
    return logs
        .where((l) => !l.completedAt.isBefore(cutoff))
        .fold<int>(0, (sum, l) => sum + l.durationMinutes);
  }

  /// Prioritizes cooling-friendly and seated-friendly routines on hot or low-spoon days.
  static List<ExerciseRoutine> prioritizedRoutines({
    required bool heatWarning,
    required bool lowSpoon,
  }) {
    final copy = List<ExerciseRoutine>.from(curatedMsRoutines);
    if (!heatWarning && !lowSpoon) return copy;

    int score(ExerciseRoutine r) {
      var s = 0;
      if (heatWarning && r.isCoolingFriendly) s += 4;
      if (lowSpoon && r.isSeatedFriendly) s += 3;
      if (r.isCoolingFriendly) s += 1;
      if (r.isSeatedFriendly) s += 1;
      s -= r.estimatedSpoons;
      return s;
    }

    copy.sort((a, b) => score(b).compareTo(score(a)));
    return copy;
  }
}
