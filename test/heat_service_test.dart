import 'package:flutter_test/flutter_test.dart';
import 'package:ms_companion/features/heat/heat_service.dart';

void main() {
  group('HeatService.evaluate', () {
    test('returns no warning when below thresholds', () {
      final snap = HeatService.evaluate(
        tempC: 21.0,
        apparentTempC: 22.0,
        humidityPercent: 50,
        maxForecastTempC: 24.0,
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
      );
      expect(snap.isWarning, isFalse);
    });

    test('triggers warning when temperature exceeds threshold', () {
      final snap = HeatService.evaluate(
        tempC: 27.5,
        apparentTempC: 27.0,
        humidityPercent: 60,
        maxForecastTempC: 29.0,
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
      );
      expect(snap.isWarning, isTrue);
      expect(snap.reason, contains('Temperature'));
    });

    test('formats Celsius and Fahrenheit correctly', () {
      expect(HeatWeatherSnapshot.formatTemp(25.0, 'C'), '25.0°C');
      expect(HeatWeatherSnapshot.formatTemp(25.0, 'F'), '77.0°F');
    });
  });
}
