import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../../core/database/app_database.dart';

class GeocodedCity {
  const GeocodedCity({
    required this.name,
    required this.lat,
    required this.lon,
    this.admin1,
    this.country,
    this.countryCode,
  });

  final String name;
  final double lat;
  final double lon;
  final String? admin1;
  final String? country;
  final String? countryCode;

  /// Human-readable label with region/country context for disambiguation.
  String get displayName {
    final parts = <String>[
      name,
      if (admin1 != null &&
          admin1!.isNotEmpty &&
          admin1!.toLowerCase() != name.toLowerCase())
        admin1!,
      if (country != null && country!.isNotEmpty) country!,
    ];
    return parts.join(', ');
  }

  bool matchesAllQualifiers(List<String> qualifiers) {
    final fields = [
      if (admin1 != null) admin1!.toLowerCase(),
      if (country != null) country!.toLowerCase(),
      if (countryCode != null) countryCode!.toLowerCase(),
    ];
    return qualifiers.every(
      (q) => fields.any((f) => f == q || f.contains(q)),
    );
  }
}

class HeatWeatherSnapshot {
  const HeatWeatherSnapshot({
    required this.tempC,
    required this.apparentTempC,
    required this.humidityPercent,
    required this.maxForecastTempC,
    required this.isWarning,
    required this.reason,
    this.locationLabel = '',
  });

  final double tempC;
  final double apparentTempC;
  final int humidityPercent;
  final double maxForecastTempC;
  final bool isWarning;
  final String reason;
  final String locationLabel;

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

  /// Searches matching cities via Open-Meteo's keyless geocoding API,
  /// supporting comma-separated qualifiers such as "Melbourne, Australia".
  Future<List<GeocodedCity>> searchCities(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];

    final parts = trimmed
        .split(',')
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return const [];

    final cityQuery = parts.first;
    final qualifiers = parts.skip(1).map((q) => q.toLowerCase()).toList();

    try {
      final uri = Uri.parse(
        'https://geocoding-api.open-meteo.com/v1/search'
        '?name=${Uri.encodeQueryComponent(cityQuery)}&count=10&language=en&format=json',
      );
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 6));
      if (response.statusCode != 200) return const [];
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final results = json['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) return const [];

      final mapped = results.whereType<Map<String, dynamic>>().map((item) {
        return GeocodedCity(
          name: (item['name'] as String?) ?? cityQuery,
          lat: (item['latitude'] as num).toDouble(),
          lon: (item['longitude'] as num).toDouble(),
          admin1: item['admin1'] as String?,
          country: item['country'] as String?,
          countryCode: item['country_code'] as String?,
        );
      }).toList();

      if (qualifiers.isEmpty) return mapped;
      return mapped.where((c) => c.matchesAllQualifiers(qualifiers)).toList();
    } catch (_) {
      return const [];
    }
  }

  /// Resolves a city name via Open-Meteo's keyless geocoding API.
  Future<({String name, double lat, double lon})?> geocodeCity(
      String cityName) async {
    final results = await searchCities(cityName);
    if (results.isEmpty) return null;
    final first = results.first;
    return (name: first.displayName, lat: first.lat, lon: first.lon);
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
    String locationLabel = '',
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
      locationLabel: locationLabel,
    );
  }

  /// Fetches current weather from Open-Meteo (keyless). Uses GPS if enabled
  /// & permitted; otherwise uses saved fallback coordinates.
  Future<HeatWeatherSnapshot> fetchCurrentWeather(HeatSetting settings) async {
    double lat = settings.savedLat;
    double lon = settings.savedLon;
    bool usedGps = false;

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
          usedGps = true;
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
      '&daily=temperature_2m_max'
      '&timezone=auto'
      '&forecast_days=1',
    );

    final response = await _client.get(uri).timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw Exception('Weather request failed (${response.statusCode})');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final current = json['current'] as Map<String, dynamic>;
    final hourly = json['hourly'] as Map<String, dynamic>?;
    final hourlyTemps = (hourly?['temperature_2m'] as List<dynamic>?)
            ?.whereType<num>()
            .map((e) => e.toDouble())
            .toList() ??
        const <double>[];
    final daily = json['daily'] as Map<String, dynamic>?;
    final dailyMaxTemps = (daily?['temperature_2m_max'] as List<dynamic>?)
            ?.whereType<num>()
            .map((e) => e.toDouble())
            .toList() ??
        const <double>[];

    final tempC = (current['temperature_2m'] as num).toDouble();
    final apparentC = (current['apparent_temperature'] as num).toDouble();
    final humidity = (current['relative_humidity_2m'] as num).round();
    final maxTemp = dailyMaxTemps.isNotEmpty
        ? dailyMaxTemps.first
        : hourlyTemps.isEmpty
            ? tempC
            : hourlyTemps.reduce((a, b) => a > b ? a : b);

    final locationLabel = usedGps
        ? 'Current GPS (${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)})'
        : settings.savedCityName;

    return evaluate(
      tempC: tempC,
      apparentTempC: apparentC,
      humidityPercent: humidity,
      maxForecastTempC: maxTemp,
      tempThresholdC: settings.tempThresholdC,
      apparentThresholdC: settings.apparentTempThresholdC,
      locationLabel: locationLabel,
    );
  }
}
