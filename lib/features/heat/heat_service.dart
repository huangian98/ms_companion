import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../../core/database/app_database.dart';

class HeatWeatherSnapshot {
  const HeatWeatherSnapshot({
    required this.tempC,
    required this.apparentTempC,
    required this.humidityPercent,
    required this.maxForecastTempC,
    required this.isWarning,
    required this.reason,
  });

  final double tempC;
  final double apparentTempC;
  final int humidityPercent;
  final double maxForecastTempC;
  final bool isWarning;
  final String reason;

  static String formatTemp(double c, String unit) {
    if (unit == 'F') {
      final f = (c * 9 / 5) + 32;
      return '${f.toStringAsFixed(1)}°F';
    }
    return '${c.toStringAsFixed(1)}°C';
  }
}

class HeatService {
  HeatService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  void dispose() => _client.close();

  /// Resolves a city name via Open-Meteo's keyless geocoding API.
  Future<({String name, double lat, double lon})?> geocodeCity(
      String cityName) async {
    final trimmed = cityName.trim();
    if (trimmed.isEmpty) return null;
    try {
      final uri = Uri.parse(
        'https://geocoding-api.open-meteo.com/v1/search'
        '?name=${Uri.encodeQueryComponent(trimmed)}&count=1',
      );
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 6));
      if (response.statusCode != 200) return null;
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final results = json['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) return null;
      final first = results.first as Map<String, dynamic>;
      return (
        name: (first['name'] as String?) ?? trimmed,
        lat: (first['latitude'] as num).toDouble(),
        lon: (first['longitude'] as num).toDouble(),
      );
    } catch (_) {
      return null;
    }
  }

  static const List<String> coolingTips = [
    'Use a cooling vest, neck wrap, or cold pack on wrists/neck.',
    'Drink chilled water or electrolyte fluids regularly.',
    'Stay in shaded or air-conditioned spaces during peak sun.',
    'Take a lukewarm/cool shower if Uhthoff symptoms flare.',
    'Pace demanding tasks for cooler morning or evening hours.',
  ];

  /// Evaluates weather data against user thresholds (pure logic for easy testing).
  static HeatWeatherSnapshot evaluate({
    required double tempC,
    required double apparentTempC,
    required int humidityPercent,
    required double maxForecastTempC,
    required double tempThresholdC,
    required double apparentThresholdC,
  }) {
    final reasons = <String>[];
    if (tempC >= tempThresholdC) {
      reasons.add('Temperature (${tempC.toStringAsFixed(1)}°C) exceeds limit');
    }
    if (apparentTempC >= apparentThresholdC) {
      reasons.add(
          'Feels-like (${apparentTempC.toStringAsFixed(1)}°C) exceeds limit');
    }
    if (maxForecastTempC >= tempThresholdC && reasons.isEmpty) {
      reasons.add(
          'Peak forecast today (${maxForecastTempC.toStringAsFixed(1)}°C) exceeds limit');
    }

    return HeatWeatherSnapshot(
      tempC: tempC,
      apparentTempC: apparentTempC,
      humidityPercent: humidityPercent,
      maxForecastTempC: maxForecastTempC,
      isWarning: reasons.isNotEmpty,
      reason: reasons.isEmpty
          ? 'Conditions are within your comfortable range.'
          : reasons.join(' • '),
    );
  }

  Future<HeatWeatherSnapshot> fetchCurrentWeather(HeatSetting settings) async {
    double lat = settings.savedLat;
    double lon = settings.savedLon;

    if (settings.useGps) {
      try {
        var perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) {
          perm = await Geolocator.requestPermission();
        }
        if (perm == LocationPermission.always ||
            perm == LocationPermission.whileInUse) {
          final pos = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 6),
            ),
          );
          lat = pos.latitude;
          lon = pos.longitude;
        }
      } catch (_) {
        // Fall back to saved city coordinates when GPS is unavailable.
      }
    }

    final uri = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=temperature_2m,relative_humidity_2m,apparent_temperature'
      '&hourly=temperature_2m'
      '&forecast_days=1',
    );

    final response = await _client.get(uri).timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw Exception('Weather request failed (${response.statusCode})');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final current = json['current'] as Map<String, dynamic>;
    final hourly = json['hourly'] as Map<String, dynamic>;
    final hourlyTemps = (hourly['temperature_2m'] as List<dynamic>)
        .map((e) => (e as num).toDouble())
        .toList();

    final tempC = (current['temperature_2m'] as num).toDouble();
    final apparentC = (current['apparent_temperature'] as num).toDouble();
    final humidity = (current['relative_humidity_2m'] as num).round();
    final maxTemp = hourlyTemps.isEmpty
        ? tempC
        : hourlyTemps.reduce((a, b) => a > b ? a : b);

    return evaluate(
      tempC: tempC,
      apparentTempC: apparentC,
      humidityPercent: humidity,
      maxForecastTempC: maxTemp,
      tempThresholdC: settings.tempThresholdC,
      apparentThresholdC: settings.apparentTempThresholdC,
    );
  }
}
