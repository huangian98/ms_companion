import 'dart:math';

import '../../core/database/app_database.dart';

class SymbolDigitPair {
  const SymbolDigitPair({required this.symbol, required this.digit});

  final String symbol;
  final int digit;
}

class PdqQuestion {
  const PdqQuestion({required this.domain, required this.prompt});

  final String domain;
  final String prompt;
}

enum BrainFogLevel {
  baselineNotSet,
  withinBaseline,
  mildSignal,
  noticeableSignal,
}

class BrainFogAssessment {
  const BrainFogAssessment({
    required this.level,
    required this.label,
    required this.detail,
  });

  final BrainFogLevel level;
  final String label;
  final String detail;
}

class CognitiveTestLogic {
  /// Six high-contrast, distinct geometric symbols for MS visual accessibility.
  static const List<String> symbols = ['●', '▲', '■', '★', '◆', '✚'];

  /// Evidence-based 5-item Perceived Deficits Questionnaire (PDQ-5, MSQLI;
  /// Ritvo et al., 1997) assessing subjective brain fog domains in MS.
  /// Each item is scored 0 (Never) to 4 (Almost Always), total 0-20.
  static const List<PdqQuestion> pdq5Questions = [
    PdqQuestion(
      domain: 'Attention / Concentration',
      prompt: 'Had trouble keeping your mind on what you were doing?',
    ),
    PdqQuestion(
      domain: 'Retrospective Memory',
      prompt: 'Had trouble remembering what you did earlier in the day?',
    ),
    PdqQuestion(
      domain: 'Prospective Memory',
      prompt: 'Forgot to do something you had planned (e.g. an errand or dose)?',
    ),
    PdqQuestion(
      domain: 'Planning / Organization',
      prompt: 'Found it hard to organize your thoughts or plan a multi-step task?',
    ),
    PdqQuestion(
      domain: 'Word-Finding / Speed',
      prompt: 'Felt mentally slowed down or struggled to find the right word?',
    ),
  ];

  static const List<String> pdqScaleLabels = [
    'Never (0)',
    'Rarely (1)',
    'Sometimes (2)',
    'Often (3)',
    'Almost Always (4)',
  ];

  /// Generates a shuffled symbol-to-digit (1..6) key for a test session.
  /// When [previousKey] is provided, guarantees every symbol moves to a different
  /// digit position to avoid muscle memory across consecutive tests.
  static List<SymbolDigitPair> generateSymbolKey({
    Random? random,
    List<SymbolDigitPair>? previousKey,
  }) {
    final rng = random ?? Random();
    final shuffled = List<String>.from(symbols)..shuffle(rng);

    if (previousKey != null && previousKey.length == shuffled.length) {
      bool hasSamePosition() {
        for (var i = 0; i < shuffled.length; i++) {
          if (shuffled[i] == previousKey[i].symbol) return true;
        }
        return false;
      }

      var attempts = 0;
      while (hasSamePosition() && attempts < 25) {
        shuffled.shuffle(rng);
        attempts++;
      }
      if (hasSamePosition()) {
        // Deterministic derangement: rotate previous order by 1 position.
        for (var i = 0; i < shuffled.length; i++) {
          shuffled[i] = previousKey[(i + 1) % previousKey.length].symbol;
        }
      }
    }

    return [
      for (var i = 0; i < shuffled.length; i++)
        SymbolDigitPair(symbol: shuffled[i], digit: i + 1),
    ];
  }

  /// Calculates accuracy percentage (0-100).
  static double calculateAccuracyPercent(int score, int totalAttempts) {
    if (totalAttempts <= 0) return 0.0;
    return (score / totalAttempts) * 100.0;
  }

  /// Calculates average reaction time in milliseconds.
  static int calculateAvgReactionMs(List<int> reactionTimesMs) {
    if (reactionTimesMs.isEmpty) return 0;
    final sum = reactionTimesMs.reduce((a, b) => a + b);
    return (sum / reactionTimesMs.length).round();
  }

  /// Computes a normalized, comparable 0-100 Cognitive Score across time.
  /// Combines normalized 30s SDMT throughput (70%) + accuracy (30%), and when
  /// PDQ-5 is present blends objective performance (65%) with PDQ-5 clarity (35%).
  static int calculateCognitiveScore({
    required int score,
    required int totalAttempts,
    required int durationSeconds,
    int? pdqScore,
  }) {
    if (totalAttempts <= 0 || durationSeconds <= 0) {
      if (pdqScore == null) return 0;
      final clarity = ((20 - pdqScore.clamp(0, 20)) / 20.0) * 35.0;
      return clarity.round().clamp(0, 100);
    }

    final normalizedPer30s = (score / durationSeconds) * 30.0;
    final throughputScore = (normalizedPer30s / 30.0).clamp(0.0, 1.0) * 100.0;
    final accuracyScore = (score / totalAttempts).clamp(0.0, 1.0) * 100.0;
    final objectiveScore = 0.70 * throughputScore + 0.30 * accuracyScore;

    if (pdqScore != null) {
      final pdqClarityScore = ((20 - pdqScore.clamp(0, 20)) / 20.0) * 100.0;
      return (0.65 * objectiveScore + 0.35 * pdqClarityScore)
          .round()
          .clamp(0, 100);
    }
    return objectiveScore.round().clamp(0, 100);
  }

  /// Convenience wrapper for computing the 0-100 Cognitive Score of a stored test.
  static int scoreForTest(CognitiveTest test) {
    return calculateCognitiveScore(
      score: test.score,
      totalAttempts: test.totalAttempts,
      durationSeconds: test.durationSeconds,
      pdqScore: test.pdqScore,
    );
  }

  /// Computes personal baseline average SDMT score, reaction time, and Cognitive Score.
  /// Uses explicitly marked baseline tests if available; otherwise uses the
  /// earliest recorded test(s) as an initial baseline.
  static ({
    double avgScore,
    double avgReactionMs,
    double avgCognitiveScore,
    int count,
  })? computeBaseline(List<CognitiveTest> tests) {
    if (tests.isEmpty) return null;
    final explicit = tests.where((t) => t.isBaseline).toList();
    final source = explicit.isNotEmpty ? explicit : [tests.last];
    final avgScore =
        source.map((t) => t.score).reduce((a, b) => a + b) / source.length;
    final avgRx =
        source.map((t) => t.avgReactionMs).reduce((a, b) => a + b) /
            source.length;
    final avgCog =
        source.map(scoreForTest).reduce((a, b) => a + b) / source.length;
    return (
      avgScore: avgScore,
      avgReactionMs: avgRx,
      avgCognitiveScore: avgCog,
      count: source.length,
    );
  }

  /// Compares a test result against personal baseline + optional PDQ-5 score
  /// to surface a brain fog signal.
  static BrainFogAssessment assessBrainFog({
    required int score,
    required int avgReactionMs,
    int? pdqScore,
    required ({
      double avgScore,
      double avgReactionMs,
      double avgCognitiveScore,
      int count,
    })? baseline,
  }) {
    if (baseline == null || baseline.avgScore <= 0) {
      return const BrainFogAssessment(
        level: BrainFogLevel.baselineNotSet,
        label: 'Baseline Reference',
        detail: 'Use this check as your personal cognitive baseline.',
      );
    }

    final scoreRatio = score / baseline.avgScore;
    final rxRatio = baseline.avgReactionMs > 0
        ? avgReactionMs / baseline.avgReactionMs
        : 1.0;
    final highPdq = pdqScore != null && pdqScore >= 10;
    final modPdq = pdqScore != null && pdqScore >= 6;

    if (scoreRatio < 0.75 || rxRatio >= 1.35 || highPdq) {
      return BrainFogAssessment(
        level: BrainFogLevel.noticeableSignal,
        label: 'Noticeable Brain Fog Signal',
        detail:
            'Score ${(scoreRatio * 100).toStringAsFixed(0)}% of baseline'
            '${pdqScore != null ? ' • PDQ-5: $pdqScore/20' : ''}',
      );
    }

    if (scoreRatio < 0.90 || rxRatio >= 1.20 || modPdq) {
      return BrainFogAssessment(
        level: BrainFogLevel.mildSignal,
        label: 'Mild Brain Fog Signal',
        detail:
            'Score ${(scoreRatio * 100).toStringAsFixed(0)}% of baseline'
            '${pdqScore != null ? ' • PDQ-5: $pdqScore/20' : ''}',
      );
    }

    return BrainFogAssessment(
      level: BrainFogLevel.withinBaseline,
      label: 'Within Baseline',
      detail:
          'Score ${(scoreRatio * 100).toStringAsFixed(0)}% of baseline'
          '${pdqScore != null ? ' • PDQ-5: $pdqScore/20' : ''}',
    );
  }
}
