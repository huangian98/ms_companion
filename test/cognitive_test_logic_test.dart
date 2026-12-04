import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/features/symptoms/cognitive_test_logic.dart';

void main() {
  group('CognitiveTestLogic', () {
    test('generates 6 unique symbol-digit pairs for 1..6', () {
      final key = CognitiveTestLogic.generateSymbolKey();
      expect(key, hasLength(6));
      expect(key.map((e) => e.digit).toList(), [1, 2, 3, 4, 5, 6]);
      expect(key.map((e) => e.symbol).toSet(), hasLength(6));

      final nextKey = CognitiveTestLogic.generateSymbolKey(previousKey: key);
      expect(nextKey, hasLength(6));
      for (var i = 0; i < key.length; i++) {
        expect(nextKey[i].symbol, isNot(key[i].symbol));
      }
    });

    test('computes accuracy and average reaction time', () {
      expect(CognitiveTestLogic.calculateAccuracyPercent(0, 0), 0.0);
      expect(CognitiveTestLogic.calculateAccuracyPercent(18, 20), 90.0);
      expect(CognitiveTestLogic.calculateAvgReactionMs([]), 0);
      expect(CognitiveTestLogic.calculateAvgReactionMs([900, 1100]), 1000);
    });

    test('assesses brain fog against personal baseline and PDQ-5', () {
      final baselineTest = CognitiveTest(
        id: 1,
        completedAt: DateTime(2026, 12, 1),
        testType: 'symbol_match',
        score: 20,
        totalAttempts: 20,
        durationSeconds: 30,
        avgReactionMs: 1000,
        pdqScore: 2,
        isBaseline: true,
        notes: '',
      );
      final baseline = CognitiveTestLogic.computeBaseline([baselineTest]);
      expect(baseline, isNotNull);
      expect(baseline!.avgScore, 20.0);
      expect(baseline.avgCognitiveScore, greaterThan(70));

      final halfTime = CognitiveTestLogic.calculateCognitiveScore(
        score: 10,
        totalAttempts: 10,
        durationSeconds: 15,
      );
      final fullTime = CognitiveTestLogic.calculateCognitiveScore(
        score: 20,
        totalAttempts: 20,
        durationSeconds: 30,
      );
      expect(halfTime, fullTime);

      final clearDay = CognitiveTestLogic.calculateCognitiveScore(
        score: 20,
        totalAttempts: 20,
        durationSeconds: 30,
        pdqScore: 1,
      );
      final fogDay = CognitiveTestLogic.calculateCognitiveScore(
        score: 20,
        totalAttempts: 20,
        durationSeconds: 30,
        pdqScore: 16,
      );
      expect(fogDay, lessThan(clearDay));

      final normal = CognitiveTestLogic.assessBrainFog(
        score: 19,
        avgReactionMs: 1050,
        pdqScore: 3,
        baseline: baseline,
      );
      expect(normal.level, BrainFogLevel.withinBaseline);

      final mild = CognitiveTestLogic.assessBrainFog(
        score: 16,
        avgReactionMs: 1250,
        pdqScore: 6,
        baseline: baseline,
      );
      expect(mild.level, BrainFogLevel.mildSignal);

      final noticeable = CognitiveTestLogic.assessBrainFog(
        score: 12,
        avgReactionMs: 1450,
        pdqScore: 12,
        baseline: baseline,
      );
      expect(noticeable.level, BrainFogLevel.noticeableSignal);
    });
  });
}
