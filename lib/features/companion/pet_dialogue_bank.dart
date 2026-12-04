import 'companion_logic.dart';

class PetDialogueLine {
  const PetDialogueLine({
    required this.text,
    required this.topic,
    required this.citation,
  });

  final String text;
  final String topic;
  final String citation;
}

/// Curated bank of 100+ research-grounded MS self-management, psychological
/// flexibility, mindfulness, self-compassion, and positive psychology messages.
class PetDialogueBank {
  static const List<PetDialogueLine> petLines = [
    PetDialogueLine(
      text:
          'Sending calm warmth your way. Self-compassion buffers stress and lifts quality of life in MS.',
      topic: 'Self-Compassion in MS',
      citation: 'Nery-Hurwit et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Treat yourself today with the exact same gentleness you give to someone you care about.',
      topic: 'Self-Kindness',
      citation: 'Neff, 2003',
    ),
    PetDialogueLine(
      text:
          'Soft tactile comfort helps quiet the nervous system — let your shoulders drop while we breathe together.',
      topic: 'Mindful Grounding',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Even on slow days, small warm moments widen your emotional resilience over time.',
      topic: 'Broaden-and-Build',
      citation: 'Fredrickson, 2001',
    ),
    PetDialogueLine(
      text:
          'Notice one steady breath in and a slower breath out. You do not have to rush this moment.',
      topic: 'Mindfulness-Based Calm',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Being gentle with yourself on hard symptom days is linked with stronger resilience.',
      topic: 'Self-Compassion & Resilience',
      citation: 'Nery-Hurwit et al., 2018',
    ),
    PetDialogueLine(
      text:
          'I am right here beside you. Struggle is part of being human — never a personal failing.',
      topic: 'Common Humanity',
      citation: 'Neff, 2003',
    ),
    PetDialogueLine(
      text:
          'Unclench your jaw and let your hands rest soft. Micro-relaxation saves real daily energy.',
      topic: 'Relaxation Pacing',
      citation: 'van Kessel et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Micro-moments of lightness and affection build psychological recovery resources day by day.',
      topic: 'Positive Affect Recovery',
      citation: 'Fredrickson, 2001',
    ),
    PetDialogueLine(
      text:
          'Check how your body feels without judging it. Curious awareness replaces self-criticism.',
      topic: 'Mindful Acceptance',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Warmth and steady connection help sustain long-term fatigue self-management year after year.',
      topic: 'Long-Term Facilitators',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'You deserve kindness on the days you accomplish a lot and even more on the days you rest.',
      topic: 'Unconditional Self-Care',
      citation: 'Nery-Hurwit et al., 2018',
    ),
    PetDialogueLine(
      text:
          'You do not need to force optimism — just making space for a calm breath right now counts.',
      topic: 'Psychological Flexibility',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'I love this quiet pause with you. Every gentle reset helps balance today’s energy envelope.',
      topic: 'Energy Conservation',
      citation: 'Mathiowetz et al., 2005',
    ),
  ];

  static const List<PetDialogueLine> feedLines = [
    PetDialogueLine(
      text:
          'Thank you for the treat! Every small, steady act of daily care reinforces your stamina.',
      topic: 'Gamified Positive Care',
      citation: 'Giunti et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Yum! Keeping a glass of cool water nearby with snacks helps stave off heat-amplified fatigue.',
      topic: 'Thermoregulatory Hydration',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Happy belly! Small, achievable self-care wins keep behavioral momentum alive without burnout.',
      topic: 'Behavioral Activation',
      citation: 'van Kessel et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Remember to celebrate the steady routines you keep — consistency matters far more than intensity.',
      topic: 'Medication & Care Adherence',
      citation: 'Costello et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Simple, balanced fuel helps keep blood sugar and afternoon alertness steadier.',
      topic: 'Daytime Energy Stability',
      citation: 'Krupp et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Sitting down while prepping or enjoying food is smart ergonomics — save standing spoons for joy!',
      topic: 'Energy Conservation Course',
      citation: 'Mathiowetz et al., 2005',
    ),
    PetDialogueLine(
      text:
          'Your future self thanks you for every med dose, water sip, and quiet nourishment break today.',
      topic: 'Proactive Adherence',
      citation: 'Menzin et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Celebrating everyday routines builds lasting self-efficacy for managing MS fatigue.',
      topic: 'Self-Efficacy & Stamina',
      citation: 'Giunti et al., 2020',
    ),
    PetDialogueLine(
      text:
          'Hydration check! Even mild dehydration can heighten brain fog and sluggishness.',
      topic: 'Cognitive Alertness',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Nourishing yourself doesn’t need fancy prep — choosing simple, easy shortcuts protects your spoons.',
      topic: 'Practical Adaptation',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Notice one flavor or warm texture as you pause — mindful savoring quiets stress reactivity.',
      topic: 'Mindful Savoring',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Every time you care for yourself thoughtfully, both of our meters glow brighter!',
      topic: 'Meaningful Engagement',
      citation: 'Giunti et al., 2018',
    ),
  ];

  static const List<PetDialogueLine> restLines = [
    PetDialogueLine(
      text:
          'Resting before total exhaustion sets in protects tomorrow’s energy — zero guilt allowed.',
      topic: 'Pre-Emptive Rest',
      citation: 'Mathiowetz et al., 2005',
    ),
    PetDialogueLine(
      text:
          'Short planned breaks prevent boom-and-bust overexertion crashes later in the week.',
      topic: 'Breaking Boom-and-Bust',
      citation: 'van Kessel et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Quiet breaks keep your energy envelope steady. Breathe easy and let your eyes rest.',
      topic: 'Mindful Recovery',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Deferring a non-essential task to tomorrow is a top strategy used years after fatigue programs.',
      topic: 'Task Prioritization',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Stepping away from screens for a couple of minutes calms sensory overload and visual fatigue.',
      topic: 'Sensory Pacing',
      citation: 'Krupp et al., 2010',
    ),
    PetDialogueLine(
      text:
          'A calm 10–20 minute rest can restore clarity without throwing off tonight’s sleep drive.',
      topic: 'Rest vs. Nighttime Sleep',
      citation: 'Carney et al., 2012',
    ),
    PetDialogueLine(
      text:
          'Resting is active symptom management, not laziness. You are caring for real neuro-fatigue.',
      topic: 'MS Fatigue Psychoeducation',
      citation: 'Krupp et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Letting go of "I should finish everything right now" reduces secondary cognitive exhaustion.',
      topic: 'Cognitive Reframing',
      citation: 'van Kessel et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Putting your feet up early leaves room for the activities that truly match your values.',
      topic: 'Values-Based Pacing',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Allow yourself to drop your shoulders while resting; invisible tension drains hidden spoons.',
      topic: 'Somatic Unwinding',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Even 2-minute micro-pauses between errands lower overall fatigue buildup across the day.',
      topic: 'Micro-Pacing Cadence',
      citation: 'Mathiowetz et al., 2005',
    ),
    PetDialogueLine(
      text:
          'Choosing good enough over spotless buys you real restorative recovery time.',
      topic: 'Internal Boundaries',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Keeping rest periods cool and dim helps soothe both nerve signaling and mental fog.',
      topic: 'Cooling Rest Environment',
      citation: 'Frohman et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Bank a spoon of quiet now so later today feels steadier and calmer.',
      topic: 'Energy Budgeting',
      citation: 'Miserandino, 2003',
    ),
  ];

  static const List<PetDialogueLine> flareOrLowSpoonLines = [
    PetDialogueLine(
      text:
          'Flare days are tough, and you do not have to push through alone. One gentle step at a time.',
      topic: 'Zero-Guilt Flare Support',
      citation: 'Giunti et al., 2020',
    ),
    PetDialogueLine(
      text:
          'Slow down without guilt — your Flare Shields protect your progress so you can focus on recovery.',
      topic: 'Streak-Free Protection',
      citation: 'Giunti et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Acceptance doesn’t mean liking symptoms — it means dropping the exhausting fight against today’s limits.',
      topic: 'ACT Psychological Flexibility',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'On low-spoon days, shrink the list to true Must-Dos and move everything optional to tomorrow.',
      topic: 'Long-Term Prioritizing',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Self-criticism burns scarce mental energy; treat today’s body with steady warmth and patience.',
      topic: 'Self-Compassion in MS',
      citation: 'Nery-Hurwit et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Asking a companion, friend, or helper to handle one chore is smart, evidence-backed energy pacing.',
      topic: 'External Support Facilitator',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Your worth does not shrink when your spoon budget shrinks. Showing up gently is enough.',
      topic: 'Values & Self-Worth',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'If invisible fatigue is hard to explain, let the app’s Support templates help speak for you today.',
      topic: 'Communicating Fatigue',
      citation: 'Giunti et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Check whether heat or poor sleep is magnifying today’s flare — addressing one trigger can bring relief.',
      topic: 'Multi-Factor Awareness',
      citation: 'Frohman et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Think in tiny 15-minute windows today rather than worrying about the whole week at once.',
      topic: 'Present-Moment Anchor',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Comorbid pain or poor sleep makes everything heavier — honor extra rest needs without apology.',
      topic: 'Honoring Barriers',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'You can hold both disappointment about tough symptoms and kindness toward yourself at the same time.',
      topic: 'ACT Acceptance',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Logging one symptom note when you feel up to it helps your care team see what this wave looks like.',
      topic: 'Clinic Visit Clarity',
      citation: 'Krupp et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Use seated routines, voice notes, or shortcuts freely today — saving spoons preserves independence.',
      topic: 'Adaptive Shortcuts',
      citation: 'Mathiowetz et al., 2005',
    ),
    PetDialogueLine(
      text:
          'Sip cool water, rest your eyes, and drop every expectation that isn’t essential right now.',
      topic: 'Flare Recovery Basics',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'This wave will soften. Focus solely on comfort and steady basics right here in front of you.',
      topic: 'Cognitive De-Catastrophizing',
      citation: 'van Kessel et al., 2008',
    ),
  ];

  static const List<PetDialogueLine> heatWarningLines = [
    PetDialogueLine(
      text:
          'It is warm out today! Stay in cool shade and keep chilled water close to steady nerve conduction.',
      topic: 'Uhthoff Cooling Care',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Heat-triggered blurry vision or fatigue is Uhthoff’s phenomenon — a temporary conduction slow-down, not new damage.',
      topic: 'Uhthoff Reassurance',
      citation: 'Frohman et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Even a tiny rise in core temperature can amplify MS fatigue; cooling vests, cold water, or fans help fast.',
      topic: 'Core Temperature Control',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Pre-cool before chores or short movement — cool showers or cold drinks help you stay steady longer.',
      topic: 'Pre-Cooling Strategy',
      citation: 'Kalb et al., 2020',
    ),
    PetDialogueLine(
      text:
          'Cooling wrists, neck, and temples with a cool cloth can noticeably ease heat-related heaviness.',
      topic: 'Targeted Cooling',
      citation: 'Frohman et al., 2013',
    ),
    PetDialogueLine(
      text:
          'On humid or hot afternoons, shift errands earlier or later and choose seated stretches inside.',
      topic: 'Heat-Adapted Activity',
      citation: 'Latimer-Cheung et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Temperature sensitivity was one of the top barriers to fatigue pacing — be extra protective of your spoons today!',
      topic: 'Environmental Barriers',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Warm rooms can trigger subtle fatigue even indoors — a breeze or cool drink makes a real difference.',
      topic: 'Thermoregulation in MS',
      citation: 'Uhthoff, 1890',
    ),
    PetDialogueLine(
      text:
          'Stop early if you feel warmth rising; Uhthoff symptoms typically settle back once you cool down.',
      topic: 'Reversible Heat Waves',
      citation: 'Frohman et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Chilled water gives double protection today: cooling body temperature while preventing dehydration fog.',
      topic: 'Hydration & Thermoregulation',
      citation: 'Davis et al., 2010',
    ),
    PetDialogueLine(
      text:
          'If heat makes you feel frustrated, take a cooling rest break — symptoms reflect physics, not weakness.',
      topic: 'Heat Self-Compassion',
      citation: 'Nery-Hurwit et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Keep your movement gentle and air-conditioned today; even 5–10 mindful seated minutes counts!',
      topic: 'Adapted MS Exercise',
      citation: 'Kalb et al., 2020',
    ),
  ];

  static const List<PetDialogueLine> lowSleepMorningLines = [
    PetDialogueLine(
      text:
          'Rough night of sleep — go extra gently this morning and protect today’s Must-Dos only.',
      topic: 'Post-Poor-Sleep Pacing',
      citation: 'Braley & Boudreau, 2016',
    ),
    PetDialogueLine(
      text:
          'Fragmented sleep amplifies next-day MS fatigue and fog. Lowering today’s bar is smart adjustment.',
      topic: 'Sleep–Fatigue Link in MS',
      citation: 'Braley & Boudreau, 2016',
    ),
    PetDialogueLine(
      text:
          'Tracking morning sleep patterns helps your doctor untangle primary sleep issues from MS fatigue.',
      topic: 'Prospective Sleep Diary',
      citation: 'Carney et al., 2012',
    ),
    PetDialogueLine(
      text:
          'After a short night, 5 minutes of morning daylight helps nudge alertness without draining spoons.',
      topic: 'Circadian Support',
      citation: 'Braley & Boudreau, 2016',
    ),
    PetDialogueLine(
      text:
          'Go light on tough cognitive tasks this morning when sleep was unrefreshing — lean on checklists.',
      topic: 'Compensatory Strategies',
      citation: 'Sullivan et al., 1990',
    ),
    PetDialogueLine(
      text:
          'Notice what disrupted sleep (heat, spasticity, or racing thoughts) so we can share trends at clinic.',
      topic: 'MS Sleep Factors',
      citation: 'Carney et al., 2012',
    ),
    PetDialogueLine(
      text:
          'Plan a guilt-free quiet rest window early today rather than forcing full speed on an empty tank.',
      topic: 'Preventing Daytime Crash',
      citation: 'Mathiowetz et al., 2005',
    ),
    PetDialogueLine(
      text:
          'One poor night is only one data point — keep tonight’s wind-down calm rather than worrying all day.',
      topic: 'Insomnia CBT Framing',
      citation: 'Snyder et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Your lighter, soothing Daily Missions are ready today so you can still earn treats gently.',
      topic: 'Energy-Matched Quests',
      citation: 'Giunti et al., 2020',
    ),
    PetDialogueLine(
      text:
          'Be extra patient with word-finding or slower recall on tired mornings — pace one step at a time.',
      topic: 'Processing Speed & Sleep',
      citation: 'Benedict et al., 2017',
    ),
  ];

  static const List<PetDialogueLine> generalLines = [
    PetDialogueLine(
      text:
          'Small, consistent habits add up. Proud of you for showing up gently today!',
      topic: 'Long-Term Habit Sustainability',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Planning and prioritizing tasks are the two most durable fatigue strategies years down the road.',
      topic: '5-Year FTC Outcomes',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Values check: pick one small thing today that genuinely matters to you — not just chores.',
      topic: 'ACT Values Alignment',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Changing rigid "all-or-nothing" thoughts measurably lowers chronic fatigue distress over time.',
      topic: 'CBT for MS Fatigue',
      citation: 'van Kessel et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Eight minutes of calm mindfulness or breathwork can ease both fatigue impact and low mood.',
      topic: 'Mindfulness RCT in MS',
      citation: 'Grossman et al., 2010',
    ),
    PetDialogueLine(
      text:
          'Gentle regular movement supports mobility, mood, and fatigue — every seated stretch counts!',
      topic: 'MS Physical Activity Guidelines',
      citation: 'Latimer-Cheung et al., 2013',
    ),
    PetDialogueLine(
      text:
          'When fatigue peaks, short gentle bouts are safer and more sustainable than pushing for long marathons.',
      topic: 'Individualized MS Exercise',
      citation: 'Kalb et al., 2020',
    ),
    PetDialogueLine(
      text:
          'Brain fog isn’t laziness — slowed information processing is real, and lists or reminders are smart tools!',
      topic: 'Cognitive Compensatory Aid',
      citation: 'Sullivan et al., 1990',
    ),
    PetDialogueLine(
      text:
          'Tracking processing speed against your own resting baseline gives clearer insight than comparing to others.',
      topic: 'Personal SDMT Baseline',
      citation: 'Benedict et al., 2017',
    ),
    PetDialogueLine(
      text:
          'Expressing gratitude for one tiny thing today measurably lifts positive mood and sleep quality.',
      topic: 'Gratitude & Wellbeing',
      citation: 'Emmons & McCullough, 2003',
    ),
    PetDialogueLine(
      text:
          'Positive daily emotions build lasting coping flexibility — take 60 seconds for something that makes you smile.',
      topic: 'Broaden-and-Build Theory',
      citation: 'Fredrickson, 2001',
    ),
    PetDialogueLine(
      text:
          'Notice your thoughts like passing clouds rather than orders you have to obey right away.',
      topic: 'Cognitive Defusion (ACT)',
      citation: 'Pakenham et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Expecting "good enough" instead of spotless perfection protects real spoons every single week.',
      topic: 'Internal Coping Strategies',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Consistent DMT adherence cuts relapse risk; tying doses to a daily anchor routine makes it easier.',
      topic: 'DMT Adherence Habits',
      citation: 'Menzin et al., 2013',
    ),
    PetDialogueLine(
      text:
          'Rotating injection sites patiently lowers skin irritation and keeps treatment routines smoother.',
      topic: 'Injection Site Care',
      citation: 'Costello et al., 2008',
    ),
    PetDialogueLine(
      text:
          'Expected vs. actual Spoon calibration trains sharper intuition for how much energy tasks truly cost.',
      topic: 'Effort Calibration (More Stamina)',
      citation: 'Giunti et al., 2018',
    ),
    PetDialogueLine(
      text:
          'Sharing how your Spoons feel helps friends support you instead of leaving you to carry fatigue invisibly.',
      topic: 'Social Opportunity (COM-B)',
      citation: 'Michie et al., 2011',
    ),
    PetDialogueLine(
      text:
          'Capability + Opportunity + Motivation create lasting habits — make healthy choices easy and cozy today.',
      topic: 'COM-B Behavior Model',
      citation: 'Michie et al., 2011',
    ),
    PetDialogueLine(
      text:
          'Checking what helped your energy alongside what got in the way turns daily logs into clinic superpowers.',
      topic: 'Facilitators & Barriers',
      citation: 'Silverman et al., 2024',
    ),
    PetDialogueLine(
      text:
          'Celebrate completing even one small wellness step — small wins are how big endurance is built.',
      topic: 'Gamified Micro-Wins',
      citation: 'Giunti et al., 2020',
    ),
  ];

  static const Map<CompanionSpecies, List<PetDialogueLine>> speciesBonusLines = {
    CompanionSpecies.fox: [
      PetDialogueLine(
        text:
            'From one shade-loving fox to you: cool spots and early rest breaks keep paws nimble all day!',
        topic: 'Heat-Wise Pacing',
        citation: 'Davis et al., 2010',
      ),
      PetDialogueLine(
        text:
            'Even clever foxes delegate chores when energy dips — check your Support templates anytime!',
        topic: 'Supportive Facilitation',
        citation: 'Silverman et al., 2024',
      ),
    ],
    CompanionSpecies.otter: [
      PetDialogueLine(
        text:
            'Float smoothly like an otter today: chilled water sips and gentle breaks carry you further than rushing.',
        topic: 'Cool Fluid Pacing',
        citation: 'Frohman et al., 2013',
      ),
      PetDialogueLine(
        text:
            'Otters hold paws while resting — leaning on loved ones helps energy habits stick long-term.',
        topic: 'Social Connectedness',
        citation: 'Silverman et al., 2024',
      ),
    ],
    CompanionSpecies.owl: [
      PetDialogueLine(
        text:
            'Owl wisdom for brain fog: write down 3 priorities early and let reminders carry the mental load.',
        topic: 'Cognitive Aids',
        citation: 'Sullivan et al., 1990',
      ),
      PetDialogueLine(
        text:
            'Consistent sleep schedules and quiet wind-downs sharpen next-day clarity like a rested owl.',
        topic: 'Sleep Diary Hygiene',
        citation: 'Carney et al., 2012',
      ),
    ],
    CompanionSpecies.cat: [
      PetDialogueLine(
        text:
            'Blanket Cat rule #1: curl up guilt-free BEFORE exhaustion hits — naps are smart energy banking!',
        topic: 'Energy Conservation',
        citation: 'Mathiowetz et al., 2005',
      ),
      PetDialogueLine(
        text:
            'Notice how a cat stretches slowly and pauses often? Micro-breaks protect mobility and comfort.',
        topic: 'Gentle Mobility Breaks',
        citation: 'Latimer-Cheung et al., 2013',
      ),
    ],
    CompanionSpecies.bunny: [
      PetDialogueLine(
        text:
            'Even bouncy bunnies rest in soft shade between hops — alternate active tasks with quiet pauses!',
        topic: 'Interval Pacing',
        citation: 'Kalb et al., 2020',
      ),
      PetDialogueLine(
        text:
            'Wiggle those worries loose with kind self-talk — self-compassion cushions tough symptom swings.',
        topic: 'Self-Compassion Resilience',
        citation: 'Nery-Hurwit et al., 2018',
      ),
    ],
    CompanionSpecies.bear: [
      PetDialogueLine(
        text:
            'Honey Bear reminder: warm boundaries keep your energy safe — saying no to extras is strength.',
        topic: 'Boundary Setting',
        citation: 'Silverman et al., 2024',
      ),
      PetDialogueLine(
        text:
            'Bears hibernate guilt-free when needed — honor heavy sleep or fatigue days with cozy patience.',
        topic: 'ACT Acceptance',
        citation: 'Pakenham et al., 2018',
      ),
    ],
  };

  /// All distinct lines across every context and species pool.
  static List<PetDialogueLine> get allLines => [
        ...petLines,
        ...feedLines,
        ...restLines,
        ...flareOrLowSpoonLines,
        ...heatWarningLines,
        ...lowSleepMorningLines,
        ...generalLines,
        for (final list in speciesBonusLines.values) ...list,
      ];

  /// Selects a context-aware, research-backed encouragement line.
  static PetDialogueLine pickLine({
    required bool flareMode,
    required bool heatWarning,
    required bool lowSpoon,
    bool lowSleepOrMorning = false,
    CompanionSpecies? species,
    String trigger = 'general',
    int index = 0,
  }) {
    final speciesExtras =
        species != null ? (speciesBonusLines[species] ?? const []) : const [];

    final List<PetDialogueLine> pool = switch (trigger) {
      'feed' => feedLines,
      'pet' => [...petLines, ...speciesExtras],
      'rest' => restLines,
      _ when flareMode || lowSpoon => flareOrLowSpoonLines,
      _ when heatWarning => heatWarningLines,
      _ when lowSleepOrMorning => lowSleepMorningLines,
      _ => [...generalLines, ...speciesExtras],
    };

    final safeIdx = index.abs() % pool.length;
    return pool[safeIdx];
  }
}
