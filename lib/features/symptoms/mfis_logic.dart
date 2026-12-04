class MfisQuestion {
  const MfisQuestion({required this.subscale, required this.prompt});

  final String subscale; // physical, cognitive, psychosocial
  final String prompt;
}

class MfisLogic {
  /// Validated 5-item Modified Fatigue Impact Scale (MFIS-5, MSQLI; Ritvo et al., 1997).
  /// Each item is scored 0 (Never) to 4 (Almost Always) over the past 4 weeks.
  static const List<MfisQuestion> questions = [
    MfisQuestion(
      subscale: 'cognitive',
      prompt: 'Been less alert?',
    ),
    MfisQuestion(
      subscale: 'psychosocial',
      prompt: 'Been limited in your ability to do things away from home?',
    ),
    MfisQuestion(
      subscale: 'physical',
      prompt: 'Had trouble maintaining physical effort for long periods?',
    ),
    MfisQuestion(
      subscale: 'physical',
      prompt: 'Been less able to complete tasks that require physical effort?',
    ),
    MfisQuestion(
      subscale: 'cognitive',
      prompt: 'Had trouble concentrating?',
    ),
  ];

  static ({int total, int physical, int cognitive, int psychosocial})
      computeScores(List<int> answers) {
    var physical = 0;
    var cognitive = 0;
    var psychosocial = 0;
    for (var i = 0; i < questions.length && i < answers.length; i++) {
      final val = answers[i].clamp(0, 4);
      switch (questions[i].subscale) {
        case 'physical':
          physical += val;
        case 'cognitive':
          cognitive += val;
        case 'psychosocial':
          psychosocial += val;
      }
    }
    return (
      total: physical + cognitive + psychosocial,
      physical: physical,
      cognitive: cognitive,
      psychosocial: psychosocial,
    );
  }

  static String impactLabel(int total) {
    if (total <= 5) return 'Low Fatigue Impact';
    if (total <= 11) return 'Moderate Fatigue Impact';
    return 'High Fatigue Impact';
  }
}
