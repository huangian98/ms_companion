class MoodScreenerQuestion {
  const MoodScreenerQuestion({
    required this.subscale,
    required this.prompt,
  });

  final String subscale; // depression (PHQ-2), anxiety (GAD-2)
  final String prompt;
}

class MoodScreenerResult {
  const MoodScreenerResult({
    required this.phq2Score,
    required this.gad2Score,
    required this.totalScore,
    required this.phq2Elevated,
    required this.gad2Elevated,
    required this.severityLabel,
    required this.guidanceSummary,
  });

  final int phq2Score;
  final int gad2Score;
  final int totalScore;
  final bool phq2Elevated;
  final bool gad2Elevated;
  final String severityLabel;
  final String guidanceSummary;
}

/// Validated ultra-brief 4-item PHQ-4 (PHQ-2 depression + GAD-2 anxiety)
/// screener (Kroenke et al., 2003, 2007, 2009).
class MoodScreenerLogic {
  static const List<String> scaleLabels = [
    '0 — Not at all',
    '1 — Several days',
    '2 — More than half the days',
    '3 — Nearly every day',
  ];

  static const List<MoodScreenerQuestion> questions = [
    MoodScreenerQuestion(
      subscale: 'depression',
      prompt: 'Little interest or pleasure in doing things?',
    ),
    MoodScreenerQuestion(
      subscale: 'depression',
      prompt: 'Feeling down, depressed, or hopeless?',
    ),
    MoodScreenerQuestion(
      subscale: 'anxiety',
      prompt: 'Feeling nervous, anxious, or on edge?',
    ),
    MoodScreenerQuestion(
      subscale: 'anxiety',
      prompt: 'Not being able to stop or control worrying?',
    ),
  ];

  static MoodScreenerResult evaluate(List<int> answers) {
    var phq2 = 0;
    var gad2 = 0;
    for (var i = 0; i < questions.length && i < answers.length; i++) {
      final score = answers[i].clamp(0, 3);
      if (questions[i].subscale == 'depression') {
        phq2 += score;
      } else {
        gad2 += score;
      }
    }
    return evaluateTotals(phq2Score: phq2, gad2Score: gad2);
  }

  static MoodScreenerResult evaluateTotals({
    required int phq2Score,
    required int gad2Score,
  }) {
    final safePhq2 = phq2Score.clamp(0, 6);
    final safeGad2 = gad2Score.clamp(0, 6);
    final total = safePhq2 + safeGad2;
    final phq2Elevated = safePhq2 >= 3;
    final gad2Elevated = safeGad2 >= 3;

    final String severity;
    if (total <= 2) {
      severity = 'Minimal / Normal';
    } else if (total <= 5) {
      severity = 'Mild';
    } else if (total <= 8) {
      severity = 'Moderate';
    } else {
      severity = 'Elevated / Severe';
    }

    final String guidance;
    if (phq2Elevated || gad2Elevated) {
      final parts = <String>[
        if (phq2Elevated) 'PHQ-2 ($safePhq2/6)',
        if (gad2Elevated) 'GAD-2 ($safeGad2/6)',
      ];
      guidance =
          'Your ${parts.join(' and ')} score is in the elevated range (>=3). '
          'Invisible mood & anxiety symptoms are common and treatable in MS — '
          'consider sharing your Visit Prep PDF with your neurologist or care team, '
          'or trying MS support helplines / mindful grounding below.';
    } else if (total >= 3) {
      guidance =
          'Mild emotional strain noted ($total/12). Gentle pacing, social support, '
          'and brief mindfulness breaks can help buffer tough symptom weeks.';
    } else {
      guidance =
          'Scores are currently in the minimal range ($total/12). Keep checking in '
          'periodically alongside physical symptoms.';
    }

    return MoodScreenerResult(
      phq2Score: safePhq2,
      gad2Score: safeGad2,
      totalScore: total,
      phq2Elevated: phq2Elevated,
      gad2Elevated: gad2Elevated,
      severityLabel: severity,
      guidanceSummary: guidance,
    );
  }
}
