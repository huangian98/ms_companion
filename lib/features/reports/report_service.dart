import 'dart:io';
import 'dart:typed_data';

import 'package:csv/csv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/database/app_database.dart';
import '../../core/format/app_date_formats.dart';
import '../medications/medication_logic.dart';
import '../symptoms/cognitive_test_logic.dart';
import '../symptoms/fatigue_factors_logic.dart';
import '../symptoms/mood_screener_logic.dart';

class ReportService {
  /// Builds a Neurologist Visit Prep PDF in memory.
  static Future<Uint8List> buildNeurologistVisitPdf({
    required HealthProfile profile,
    required List<Medication> medications,
    required List<MedicationLog> medLogs,
    required List<SymptomCheckIn> checkIns,
    required List<FlareLog> flares,
    List<ExerciseLog> exerciseLogs = const [],
    List<CognitiveTest> cognitiveTests = const [],
    List<MfisCheckIn> mfisCheckIns = const [],
    List<MoodScreening> moodScreenings = const [],
  }) async {
    final doc = pw.Document();
    final adherence = MedicationLogic.calculateAdherencePercent(medLogs);

    double avg(Iterable<int> values) {
      if (values.isEmpty) return 0;
      return values.reduce((a, b) => a + b) / values.length;
    }

    final avgFatigue = avg(checkIns.map((c) => c.fatigue));
    final avgFog = avg(checkIns.map((c) => c.brainFog));
    final avgPain = avg(checkIns.map((c) => c.spasticityPain));
    final factorSummary = FatigueFactorsLogic.summarizeCheckIns(checkIns);

    doc.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text('Neurologist Visit Prep Summary'),
          ),
          pw.Text(
            'Generated: ${AppDateFormats.yMMMdJm.format(DateTime.now())}',
          ),
          pw.SizedBox(height: 12),
          pw.Text('Patient: ${profile.fullName.isEmpty ? "Not set" : profile.fullName}'),
          pw.Text('MS Type: ${profile.msType}'),
          pw.Text('Allergies: ${profile.allergies.isEmpty ? "None" : profile.allergies}'),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Medications & Adherence')),
          pw.Text('Overall logged adherence: ${adherence.toStringAsFixed(1)}%'),
          pw.SizedBox(height: 6),
          if (medications.isEmpty)
            pw.Text('No active medications recorded.')
          else
            ...medications.map(
              (m) => pw.Bullet(
                text: '${m.name} (${m.dosage}) - ${m.category}, ${m.scheduleType}',
              ),
            ),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Symptom Averages (Last ${checkIns.length} Check-Ins)')),
          pw.Text('Fatigue: ${avgFatigue.toStringAsFixed(1)} / 5'),
          pw.Text('Brain Fog: ${avgFog.toStringAsFixed(1)} / 5'),
          pw.Text('Spasticity / Pain: ${avgPain.toStringAsFixed(1)} / 5'),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Flare / Relapse History')),
          if (flares.isEmpty)
            pw.Text('No flares recorded.')
          else
            ...flares.map(
              (f) => pw.Bullet(
                text: '${AppDateFormats.yMMMd.format(f.startDate)}: ${f.symptoms} (Severity ${f.severity}/5)',
              ),
            ),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Exercise & Activity')),
          if (exerciseLogs.isEmpty)
            pw.Text('No exercise sessions recorded.')
          else
            pw.Text(
              'Logged sessions: ${exerciseLogs.length} - Total duration: ${exerciseLogs.fold<int>(0, (s, e) => s + e.durationMinutes)} min',
            ),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Cognitive Function Checks')),
          if (cognitiveTests.isEmpty)
            pw.Text('No cognitive checks recorded.')
          else ...[
            if (CognitiveTestLogic.computeBaseline(cognitiveTests)
                case final base?)
              pw.Text(
                'Personal Baseline Cognitive Score: ${base.avgCognitiveScore.round()}/100',
              ),
            ...cognitiveTests.take(5).map(
                  (t) => pw.Bullet(
                    text:
                        '${AppDateFormats.yMMMd.format(t.completedAt)}: Cognitive Score ${CognitiveTestLogic.scoreForTest(t)}/100 - SDMT ${t.score}/${t.totalAttempts} (${t.avgReactionMs} ms avg)',
                  ),
                ),
          ],
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('MFIS-5 Fatigue Impact')),
          if (mfisCheckIns.isEmpty)
            pw.Text('No MFIS-5 fatigue check-ins recorded.')
          else
            ...mfisCheckIns.take(5).map(
                  (m) => pw.Bullet(
                    text:
                        '${AppDateFormats.yMMMd.format(m.completedAt)}: ${m.totalScore}/20 (Physical ${m.physicalScore}/8, Cognitive ${m.cognitiveScore}/8, Psychosocial ${m.psychosocialScore}/4)',
                  ),
                ),
          pw.SizedBox(height: 16),
          pw.Header(
            level: 1,
            child: pw.Text('Fatigue Helpers & Barriers (COM-B)'),
          ),
          if (factorSummary.topHelpers.isEmpty &&
              factorSummary.topBarriers.isEmpty)
            pw.Text('No fatigue helpers or barriers tagged yet.')
          else ...[
            if (factorSummary.topHelpers.isNotEmpty)
              pw.Text(
                'Top Helpers: ${factorSummary.topHelpers.take(4).map((e) => '${e.key} (${e.value}x)').join(', ')}',
              ),
            if (factorSummary.topBarriers.isNotEmpty)
              pw.Text(
                'Top Barriers: ${factorSummary.topBarriers.take(4).map((e) => '${e.key} (${e.value}x)').join(', ')}',
              ),
          ],
          pw.SizedBox(height: 16),
          pw.Header(
            level: 1,
            child: pw.Text('Mood & Anxiety Screening (PHQ-2 / GAD-2)'),
          ),
          if (moodScreenings.isEmpty)
            pw.Text('No PHQ-2 / GAD-2 mood screenings recorded.')
          else
            ...moodScreenings.take(5).map((m) {
              final eval = MoodScreenerLogic.evaluateTotals(
                phq2Score: m.phq2Score,
                gad2Score: m.gad2Score,
              );
              final flags = [
                if (eval.phq2Elevated) 'PHQ-2 elevated (>=3)',
                if (eval.gad2Elevated) 'GAD-2 elevated (>=3)',
              ].join(', ');
              return pw.Bullet(
                text:
                    '${AppDateFormats.yMMMd.format(m.completedAt)}: PHQ-2 ${m.phq2Score}/6, GAD-2 ${m.gad2Score}/6, Total ${m.totalScore}/12 (${eval.severityLabel}${flags.isNotEmpty ? '; $flags' : ''})',
              );
            }),
        ],
      ),
    );

    return doc.save();
  }

  /// Neutralizes spreadsheet formula injection for free-text CSV cells.
  static String sanitizeCsvCell(String value) {
    if (value.isEmpty) return value;
    const dangerousPrefixes = ['=', '+', '-', '@', '\t', '\r'];
    if (dangerousPrefixes.any(value.startsWith)) {
      return "'$value";
    }
    return value;
  }

  /// Generates a CSV string of symptom check-ins.
  static String buildCheckInsCsv(List<SymptomCheckIn> checkIns) {
    final rows = <List<dynamic>>[
      [
        'Date',
        'Fatigue',
        'BrainFog',
        'SpasticityPain',
        'Mobility',
        'Mood',
        'Triggers',
        'Helpers',
        'Barriers',
        'Notes',
      ],
      ...checkIns.map((c) => [
            c.date.toIso8601String(),
            c.fatigue,
            c.brainFog,
            c.spasticityPain,
            c.mobility,
            c.mood,
            sanitizeCsvCell(c.triggersJson),
            sanitizeCsvCell(c.helpersJson),
            sanitizeCsvCell(c.barriersJson),
            sanitizeCsvCell(c.notes),
          ]),
    ];
    return const ListToCsvConverter().convert(rows);
  }

  /// Writes bytes to a temporary file for sharing via share_plus.
  static Future<File> writeTempFile(String filename, List<int> bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File(p.join(dir.path, filename));
    return file.writeAsBytes(bytes, flush: true);
  }
}
