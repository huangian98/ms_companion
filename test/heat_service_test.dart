import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/features/heat/heat_banner.dart';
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

  group('HeatService HTTP behavior', () {
    test('searchCities handles comma qualifiers and disambiguates city',
        () async {
      late Uri capturedUri;
      final client = MockClient((req) async {
        capturedUri = req.url;
        return http.Response(
          jsonEncode({
            'results': [
              {
                'name': 'Melbourne',
                'latitude': 28.0836,
                'longitude': -80.6081,
                'admin1': 'Florida',
                'country': 'United States',
                'country_code': 'US',
              },
              {
                'name': 'Melbourne',
                'latitude': -37.8136,
                'longitude': 144.9631,
                'admin1': 'Victoria',
                'country': 'Australia',
                'country_code': 'AU',
              },
            ],
          }),
          200,
        );
      });
      final service = HeatService(client: client);
      addTearDown(service.dispose);

      final matches = await service.searchCities('Melbourne, Australia');
      expect(capturedUri.queryParameters['name'], 'Melbourne');
      expect(matches, hasLength(1));
      expect(matches.first.displayName, 'Melbourne, Victoria, Australia');
      expect(matches.first.lat, closeTo(-37.8136, 0.0001));
      expect(matches.first.lon, closeTo(144.9631, 0.0001));
    });

    test('searchCities returns empty when qualifier does not match', () async {
      final client = MockClient((req) async {
        return http.Response(
          jsonEncode({
            'results': [
              {
                'name': 'Melbourne',
                'latitude': 28.0836,
                'longitude': -80.6081,
                'admin1': 'Florida',
                'country': 'United States',
                'country_code': 'US',
              },
            ],
          }),
          200,
        );
      });
      final service = HeatService(client: client);
      addTearDown(service.dispose);

      final matches = await service.searchCities('Melbourne, Canada');
      expect(matches, isEmpty);
    });

    test(
        'fetchCurrentWeather requests timezone=auto & daily max and sets locationLabel',
        () async {
      late Uri forecastUri;
      final client = MockClient((req) async {
        forecastUri = req.url;
        return http.Response(
          jsonEncode({
            'current': {
              'temperature_2m': 20.5,
              'apparent_temperature': 19.8,
              'relative_humidity_2m': 55,
            },
            'hourly': {
              'temperature_2m': [18.0, 20.5, 22.0],
            },
            'daily': {
              'temperature_2m_max': [28.0],
            },
          }),
          200,
        );
      });
      final service = HeatService(client: client);
      addTearDown(service.dispose);

      const settings = HeatSetting(
        id: 1,
        tempThresholdC: 26.0,
        apparentTempThresholdC: 28.0,
        useGps: false,
        savedCityName: 'Sydney, New South Wales, Australia',
        savedLat: -33.8678,
        savedLon: 151.2073,
        alertsEnabled: true,
      );

      final snap = await service.fetchCurrentWeather(settings);
      expect(forecastUri.queryParameters['timezone'], 'auto');
      expect(forecastUri.queryParameters['daily'], 'temperature_2m_max');
      expect(forecastUri.queryParameters['latitude'], '-33.8678');
      expect(forecastUri.queryParameters['longitude'], '151.2073');
      expect(snap.locationLabel, 'Sydney, New South Wales, Australia');
      expect(snap.maxForecastTempC, 28.0);
      expect(snap.isWarning, isTrue);
      expect(snap.reason, contains('Peak forecast today (28.0°C)'));
    });
  });

  group('HeatBanner settings dialog', () {
    testWidgets('saving fallback city disposes controller safely and updates weather',
        (tester) async {
      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      final client = MockClient((req) async {
        if (req.url.host == 'geocoding-api.open-meteo.com') {
          return http.Response(
            jsonEncode({
              'results': [
                {
                  'name': 'Sydney',
                  'latitude': -33.8678,
                  'longitude': 151.2073,
                  'admin1': 'New South Wales',
                  'country': 'Australia',
                  'country_code': 'AU',
                },
              ],
            }),
            200,
          );
        }
        final lat = double.parse(req.url.queryParameters['latitude']!);
        final isSydney = (lat - (-33.8678)).abs() < 0.01;
        return http.Response(
          jsonEncode({
            'current': {
              'temperature_2m': isSydney ? 23.4 : 18.0,
              'apparent_temperature': isSydney ? 22.9 : 17.5,
              'relative_humidity_2m': 52,
            },
            'hourly': {
              'temperature_2m': [18.0, 23.4],
            },
            'daily': {
              'temperature_2m_max': [isSydney ? 24.0 : 19.0],
            },
          }),
          200,
        );
      });

      final heatService = HeatService(client: client);
      addTearDown(heatService.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            heatServiceProvider.overrideWithValue(heatService),
          ],
          child: const MaterialApp(
            home: Scaffold(body: HeatBanner()),
          ),
        ),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Heat Risk Low: 18.0°C'), findsOneWidget);

      await tester.tap(find.byTooltip('Heat Settings'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Fallback City'),
        'Sydney, Australia',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      final updated = await db.getHeatSettings();
      expect(updated.useGps, isFalse);
      expect(updated.savedCityName, 'Sydney, New South Wales, Australia');
      expect(updated.savedLat, closeTo(-33.8678, 0.0001));
      expect(updated.savedLon, closeTo(151.2073, 0.0001));

      expect(find.text('Heat Risk Low: 23.4°C'), findsOneWidget);
      expect(find.text('Sydney, New South Wales, Australia'), findsOneWidget);

      // Unmount widget tree and flush Drift's zero-duration stream cleanup timer.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await db.close();
    });
  });
}
