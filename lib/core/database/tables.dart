import 'package:drift/drift.dart';

/// User's MS profile & emergency details (single-row table).
class HealthProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text().withDefault(const Constant(''))();
  TextColumn get msType =>
      text().withDefault(const Constant('RRMS'))(); // RRMS, SPMS, PPMS, CIS
  DateTimeColumn get diagnosisDate => dateTime().nullable()();
  TextColumn get bloodType => text().withDefault(const Constant(''))();
  TextColumn get allergies => text().withDefault(const Constant(''))();
  TextColumn get emergencyNotes => text().withDefault(const Constant(''))();
  TextColumn get emergencyContactName =>
      text().withDefault(const Constant(''))();
  TextColumn get emergencyContactPhone =>
      text().withDefault(const Constant(''))();
  TextColumn get regionCode => text().withDefault(const Constant('GLOBAL'))();
  TextColumn get tempUnit => text().withDefault(const Constant('C'))(); // C or F
  IntColumn get dailySpoonBudget =>
      integer().withDefault(const Constant(12))();
  IntColumn get dailyHydrationGoalMl =>
      integer().withDefault(const Constant(2000))();
}

/// Care team contacts (neurologist, MS nurse, GP, pharmacy).
class CareTeamMembers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get role => text()(); // neurologist, ms_nurse, gp, pharmacy, other
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get clinic => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Medications: daily pills, cyclic injections, infusions, PRN meds.
class Medications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get category =>
      text()(); // pill, injection, infusion, prn
  TextColumn get dosage => text()();
  TextColumn get scheduleType =>
      text()(); // daily, interval_days, weekly, monthly, prn
  IntColumn get intervalDays => integer().withDefault(const Constant(1))();
  TextColumn get reminderTime =>
      text().withDefault(const Constant('08:00'))(); // HH:mm
  BoolColumn get trackInjectionSite =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get nextDueAt => dateTime().nullable()();
  IntColumn get remainingAmount => integer().nullable()();
  IntColumn get refillThreshold => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Dose adherence & injection-site history.
class MedicationLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get medicationId =>
      integer().references(Medications, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get loggedAt => dateTime()();
  TextColumn get status => text()(); // taken, skipped, snoozed
  TextColumn get injectionSite => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Quick 1-tap daily symptom & wellbeing check-ins.
class SymptomCheckIns extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  IntColumn get fatigue => integer().withDefault(const Constant(1))(); // 1-5
  IntColumn get brainFog => integer().withDefault(const Constant(1))(); // 1-5
  IntColumn get spasticityPain =>
      integer().withDefault(const Constant(1))(); // 1-5
  IntColumn get mobility => integer().withDefault(const Constant(1))(); // 1-5
  IntColumn get mood => integer().withDefault(const Constant(3))(); // 1-5
  TextColumn get triggersJson => text().withDefault(const Constant('[]'))();
  TextColumn get helpersJson => text().withDefault(const Constant('[]'))();
  TextColumn get barriersJson => text().withDefault(const Constant('[]'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Relapse / flare-up timeline.
class FlareLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get symptoms => text()();
  IntColumn get severity => integer().withDefault(const Constant(3))(); // 1-5
  TextColumn get treatmentNotes => text().withDefault(const Constant(''))();
}

/// Daily energy ("Spoon") & hydration pacing logs.
class PacingLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  IntColumn get spoonsUsed => integer().withDefault(const Constant(0))();
  IntColumn get hydrationMl => integer().withDefault(const Constant(0))();
}

/// Heat sensitivity (Uhthoff's phenomenon) settings.
class HeatSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get tempThresholdC =>
      real().withDefault(const Constant(26.0))();
  RealColumn get apparentTempThresholdC =>
      real().withDefault(const Constant(28.0))();
  BoolColumn get useGps => boolean().withDefault(const Constant(true))();
  TextColumn get savedCityName =>
      text().withDefault(const Constant('Melbourne'))();
  RealColumn get savedLat => real().withDefault(const Constant(-37.8136))();
  RealColumn get savedLon => real().withDefault(const Constant(144.9631))();
  BoolColumn get alertsEnabled => boolean().withDefault(const Constant(true))();
}

/// Private MRI/lab/prescription document vault.
class VaultDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get category =>
      text()(); // mri, lab, prescription, insurance, other
  TextColumn get localPath => text()();
  DateTimeColumn get documentDate => dateTime()();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Appointments, MRI scans, bloodwork, and infusions.
class Appointments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get type =>
      text()(); // neuro, mri, lab, infusion, other
  DateTimeColumn get dateTimeAt => dateTime()();
  TextColumn get location => text().withDefault(const Constant(''))();
  IntColumn get reminderHoursBefore =>
      integer().withDefault(const Constant(24))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// User-saved personal assistance resources.
class PersonalResources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get category => text().withDefault(const Constant('other'))();
  TextColumn get url => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Completed MS-friendly guided routines and custom workouts.
class ExerciseLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get completedAt => dateTime()();
  TextColumn get title => text()();
  TextColumn get category => text().withDefault(const Constant('general'))();
  IntColumn get durationMinutes => integer()();
  IntColumn get effortLevel => integer().withDefault(const Constant(2))();
  IntColumn get spoonsUsed => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Cognitive function test results (e.g. Symbol-Digit processing speed).
class CognitiveTests extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get completedAt => dateTime()();
  TextColumn get testType =>
      text().withDefault(const Constant('symbol_match'))();
  IntColumn get score => integer()();
  IntColumn get totalAttempts => integer()();
  IntColumn get durationSeconds => integer()();
  IntColumn get avgReactionMs => integer().withDefault(const Constant(0))();
  IntColumn get pdqScore => integer().nullable()();
  BoolColumn get isBaseline => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Virtual pet, flare shield, and gamified care progress (single-row table).
class CompanionProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get petName => text().withDefault(const Constant('Mochi'))();
  TextColumn get petSpecies =>
      text().withDefault(const Constant('fox'))(); // fox, otter, owl, cat, bunny, bear
  TextColumn get petColor =>
      text().withDefault(const Constant('classic'))();
  TextColumn get petHat => text().withDefault(const Constant('none'))();
  TextColumn get petGlasses => text().withDefault(const Constant('none'))();
  TextColumn get petAccessory => text().withDefault(const Constant('none'))();
  TextColumn get petBackdrop => text().withDefault(const Constant('meadow'))();
  IntColumn get xp => integer().withDefault(const Constant(0))();
  IntColumn get treats => integer().withDefault(const Constant(3))();
  IntColumn get happiness => integer().withDefault(const Constant(75))();
  IntColumn get calmEnergy => integer().withDefault(const Constant(80))();
  IntColumn get flareShields => integer().withDefault(const Constant(2))();
  BoolColumn get flareCareActive =>
      boolean().withDefault(const Constant(false))();
  IntColumn get dailyPetXpEarned =>
      integer().withDefault(const Constant(0))();
  TextColumn get lastPetXpDate =>
      text().withDefault(const Constant(''))();
  IntColumn get dailyCozySleepCount =>
      integer().withDefault(const Constant(0))();
  TextColumn get lastCozySleepDate =>
      text().withDefault(const Constant(''))();
  DateTimeColumn get lastCozySleepAt => dateTime().nullable()();
  IntColumn get dailySideQuestXpEarned =>
      integer().withDefault(const Constant(0))();
  IntColumn get dailySideQuestTreatsEarned =>
      integer().withDefault(const Constant(0))();
  TextColumn get lastSideQuestDate =>
      text().withDefault(const Constant(''))();
  IntColumn get weeklyMissionRerollsUsed =>
      integer().withDefault(const Constant(0))();
  TextColumn get lastMissionRerollWeek =>
      text().withDefault(const Constant(''))();
  DateTimeColumn get lastInteractedAt => dateTime().nullable()();
}

/// Daily everyday-wellbeing missions to earn treats for the companion pet.
class DailyMissions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()(); // YYYY-MM-DD
  IntColumn get slotIndex => integer()();
  TextColumn get missionId => text()();
  TextColumn get customTitle => text().nullable()();
  TextColumn get customBenefit => text().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
}

/// Consensus Sleep Diary + Morning Energy/Readiness + optional To-Do check-in.
class MorningCheckIns extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dateKey => text()(); // YYYY-MM-DD
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get bedtimeMinutes => integer()();
  IntColumn get wakeTimeMinutes => integer()();
  IntColumn get sleepOnsetMinutes => integer().withDefault(const Constant(15))();
  IntColumn get awakeningsCount => integer().withDefault(const Constant(0))();
  IntColumn get wasoMinutes => integer().withDefault(const Constant(0))();
  IntColumn get sleepQuality => integer()(); // 1-5
  IntColumn get refreshedScore => integer()(); // 1-5
  IntColumn get energyLevel => integer()(); // 1-5
  IntColumn get readinessLevel => integer()(); // 1-5
  TextColumn get disruptorsJson => text().withDefault(const Constant('[]'))();
  TextColumn get todosJson => text().withDefault(const Constant('[]'))();
}

/// Planned daily activities with Stamina/Spoon credits & effort calibration.
class PacingTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get title => text()();
  TextColumn get loadType =>
      text().withDefault(const Constant('both'))(); // physical, cognitive, both
  TextColumn get priority =>
      text().withDefault(const Constant('must'))(); // must, nice, defer
  IntColumn get estimatedSpoons => integer().withDefault(const Constant(1))();
  IntColumn get actualSpoons => integer().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get heatWarningActive =>
      boolean().withDefault(const Constant(false))();
}

/// Modified Fatigue Impact Scale 5-item (MFIS-5) clinical fatigue check-ins.
class MfisCheckIns extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get completedAt => dateTime()();
  IntColumn get totalScore => integer()();
  IntColumn get physicalScore => integer()();
  IntColumn get cognitiveScore => integer()();
  IntColumn get psychosocialScore => integer()();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Ultra-brief 4-item PHQ-4 (PHQ-2 depression + GAD-2 anxiety) mood screening logs.
class MoodScreenings extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get completedAt => dateTime()();
  IntColumn get phq2Score => integer()();
  IntColumn get gad2Score => integer()();
  IntColumn get totalScore => integer()();
  TextColumn get notes => text().withDefault(const Constant(''))();
}
