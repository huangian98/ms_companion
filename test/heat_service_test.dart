import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ms_companion/core/database/app_database.dart';
import 'package:ms_companion/core/providers.dart';
import 'package:ms_companion/core/theme/app_theme.dart';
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
      expect(HeatWeatherSnapshot.formatWholeTemp(25.4, 'C'), '25°C');
      expect(HeatWeatherSnapshot.formatWholeTemp(25.0, 'F'), '77°F');
    });

    test('evaluateUpcomingDays flags high heat up to 5 days in advance', () {
      final upcoming = HeatService.evaluateUpcomingDays(
        dates: const [
          '2026-12-06',
          '2026-12-07',
          '2026-12-08',
          '2026-12-09',
          '2026-12-10',
          '2026-12-11',
          '2026-12-12',
        ],
        maxTempsC: const [21.0, 23.0, 29.5, 24.0, 25.0, 32.0, 35.0],
        maxApparentTempsC: const [21.5, 23.5, 31.0, 28.5, 25.5, 34.0, 36.0],
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
      );

      expect(upcoming, hasLength(5));
      expect(upcoming[0].daysAhead, 1);
      expect(upcoming[0].shortLabel, 'Tmrw');
      expect(upcoming[0].isHighHeat, isFalse);

      // Day 2 exceeds tempThresholdC (29.5 >= 26.0).
      expect(upcoming[1].isHighHeat, isTrue);
      // Day 3 triggers via apparentThresholdC (28.5 >= 28.0).
      expect(upcoming[2].isHighHeat, isTrue);
      expect(upcoming[2].reason, contains('Feels-like'));
      // Day 4 is comfortable.
      expect(upcoming[3].isHighHeat, isFalse);
      // Day 5 exceeds threshold (32.0 >= 26.0), and Day 6 is outside 5-day window.
      expect(upcoming[4].isHighHeat, isTrue);

      final snap = HeatService.evaluate(
        tempC: 21.0,
        apparentTempC: 21.5,
        humidityPercent: 50,
        maxForecastTempC: 21.0,
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
        upcomingDays: upcoming,
      );
      expect(snap.isWarning, isFalse);
      expect(snap.hasAdvanceHeatWarning, isTrue);
      expect(snap.upcomingHighHeatDays, hasLength(3));
      expect(snap.nextHighHeatDay?.daysAhead, 2);
      final summary = snap.buildAdvanceWarningSummary('C');
      expect(summary, contains('3 of the next 5 days'));
      expect(summary, contains('32.0°C'));
    });

    test('buildAdvanceWarningSummary formats single upcoming hot day', () {
      final upcoming = HeatService.evaluateUpcomingDays(
        dates: const ['2026-12-06', '2026-12-07', '2026-12-08'],
        maxTempsC: const [20.0, 29.0, 22.0],
        maxApparentTempsC: const [20.0, 30.0, 22.0],
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
      );
      final snap = HeatService.evaluate(
        tempC: 20.0,
        apparentTempC: 20.0,
        humidityPercent: 48,
        maxForecastTempC: 20.0,
        tempThresholdC: 26.0,
        apparentThresholdC: 28.0,
        upcomingDays: upcoming,
      );
      expect(
        snap.buildAdvanceWarningSummary('C'),
        contains('Tomorrow (29.0°C)'),
      );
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
      expect(
        forecastUri.queryParameters['daily'],
        'temperature_2m_max,apparent_temperature_max',
      );
      expect(forecastUri.queryParameters['forecast_days'], '6');
      expect(forecastUri.queryParameters['latitude'], '-33.8678');
      expect(forecastUri.queryParameters['longitude'], '151.2073');
      expect(snap.locationLabel, 'Sydney, New South Wales, Australia');
      expect(snap.maxForecastTempC, 28.0);
      expect(snap.isWarning, isTrue);
      expect(snap.reason, contains('Peak forecast today (28.0°C)'));
    });

    test(
        'fetchCurrentWeather detects advance high heat in next 5 days when today is cool',
        () async {
      final client = MockClient((req) async {
        return http.Response(
          jsonEncode({
            'current': {
              'temperature_2m': 19.5,
              'apparent_temperature': 19.0,
              'relative_humidity_2m': 50,
            },
            'hourly': {
              'temperature_2m': [17.0, 19.5, 21.0],
            },
            'daily': {
              'time': [
                '2026-12-06',
                '2026-12-07',
                '2026-12-08',
                '2026-12-09',
                '2026-12-10',
                '2026-12-11',
              ],
              'temperature_2m_max': [21.0, 23.0, 24.5, 30.5, 31.2, 24.0],
              'apparent_temperature_max': [21.0, 23.0, 25.0, 32.0, 33.0, 24.0],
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
        savedCityName: 'Sydney, Australia',
        savedLat: -33.8678,
        savedLon: 151.2073,
        alertsEnabled: true,
      );

      final snap = await service.fetchCurrentWeather(settings);
      expect(snap.isWarning, isFalse);
      expect(snap.hasAdvanceHeatWarning, isTrue);
      expect(snap.upcomingDays, hasLength(5));
      expect(snap.upcomingHighHeatDays, hasLength(2));
      expect(snap.upcomingHighHeatDays.first.maxTempC, 30.5);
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

    testWidgets(
        'renders 5-day advance heat outlook & cooling tips cleanly in Normal & Low-Spoon themes',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final db = AppDatabase.inMemory();
      await db.ensureDefaults();

      final client = MockClient((req) async {
        return http.Response(
          jsonEncode({
            'current': {
              'temperature_2m': 20.0,
              'apparent_temperature': 20.0,
              'relative_humidity_2m': 55,
            },
            'hourly': {
              'temperature_2m': [18.0, 20.0, 22.0],
            },
            'daily': {
              'time': [
                '2026-12-06',
                '2026-12-07',
                '2026-12-08',
                '2026-12-09',
                '2026-12-10',
                '2026-12-11',
              ],
              'temperature_2m_max': [22.0, 24.0, 29.0, 31.0, 25.0, 23.0],
              'apparent_temperature_max': [22.0, 24.5, 30.0, 33.0, 25.5, 23.0],
            },
          }),
          200,
        );
      });

      final heatService = HeatService(client: client);
      addTearDown(heatService.dispose);

      for (final isLowSpoon in [false, true]) {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              databaseProvider.overrideWithValue(db),
              heatServiceProvider.overrideWithValue(heatService),
            ],
            child: MaterialApp(
              theme: AppTheme.light(),
              darkTheme: AppTheme.lowSpoonHighContrast(),
              themeMode: isLowSpoon ? ThemeMode.dark : ThemeMode.light,
              home: const Scaffold(
                body: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: HeatBanner(),
                ),
              ),
            ),
          ),
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        await tester.pumpAndSettle();

        expect(find.text('Heat Risk Low: 20.0°C'), findsOneWidget);
        expect(find.text('2 hot day(s) in next 5d'), findsOneWidget);
        expect(find.text('Tmrw'), findsOneWidget);
        expect(find.text('View Cooling Tips'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await db.close();
    });
  });
}
