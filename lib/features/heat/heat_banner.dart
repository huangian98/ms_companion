import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/providers.dart';
import 'heat_service.dart';

final heatServiceProvider = Provider<HeatService>((ref) {
  final service = HeatService();
  ref.onDispose(service.dispose);
  return service;
});

final currentHeatProvider = FutureProvider<HeatWeatherSnapshot>((ref) async {
  final settings = await ref.watch(databaseProvider).getHeatSettings();
  final snapshot = await ref.read(heatServiceProvider).fetchCurrentWeather(settings);
  if (settings.alertsEnabled && snapshot.isWarning) {
    await ref.read(notificationServiceProvider).showHeatAlert(
          title: "Heat Warning (Uhthoff's Alert)",
          body: snapshot.reason,
        );
  }
  return snapshot;
});

class HeatBanner extends ConsumerWidget {
  const HeatBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileStreamProvider).value;
    final unit = profile?.tempUnit ?? 'C';
    final heatAsync = ref.watch(currentHeatProvider);

    return heatAsync.when(
      loading: () => const Card(
        child: ListTile(
          leading: Icon(Icons.thermostat),
          title: Text('Checking local heat risk...'),
        ),
      ),
      error: (e, _) => Card(
        child: ListTile(
          leading: const Icon(Icons.cloud_off),
          title: const Text('Heat check offline'),
          subtitle: const Text('Tap refresh when connected to check Open-Meteo.'),
          trailing: IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(currentHeatProvider),
          ),
        ),
      ),
      data: (snap) {
        final isWarn = snap.isWarning;
        final bgColor = isWarn
            ? Theme.of(context).colorScheme.errorContainer
            : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.4);
        final fgColor = isWarn
            ? Theme.of(context).colorScheme.onErrorContainer
            : Theme.of(context).colorScheme.onSurface;

        return Card(
          color: bgColor,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isWarn ? Icons.warning_amber_rounded : Icons.wb_sunny_outlined,
                      color: fgColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isWarn
                            ? "Heat Warning: ${HeatWeatherSnapshot.formatTemp(snap.tempC, unit)}"
                            : "Heat Risk Low: ${HeatWeatherSnapshot.formatTemp(snap.tempC, unit)}",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: fgColor),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Heat Settings',
                      onPressed: () => _showHeatSettingsDialog(context, ref),
                      icon: Icon(Icons.tune, color: fgColor),
                    ),
                  ],
                ),
                Text(
                  'Feels like ${HeatWeatherSnapshot.formatTemp(snap.apparentTempC, unit)} • Humidity ${snap.humidityPercent}%',
                  style: TextStyle(color: fgColor),
                ),
                const SizedBox(height: 4),
                Text(snap.reason, style: TextStyle(color: fgColor)),
                if (isWarn) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => _showCoolingTips(context),
                    icon: const Icon(Icons.ac_unit),
                    label: const Text('View Cooling Tips'),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCoolingTips(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('MS Cooling Tips'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: HeatService.coolingTips
              .map((t) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text('• $t'),
                  ))
              .toList(),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Future<void> _showHeatSettingsDialog(
      BuildContext context, WidgetRef ref) async {
    final settings = await ref.read(databaseProvider).getHeatSettings();
    double tempThresh = settings.tempThresholdC;
    double apparentThresh = settings.apparentTempThresholdC;
    bool useGps = settings.useGps;
    bool alerts = settings.alertsEnabled;
    final cityCtrl = TextEditingController(text: settings.savedCityName);

    if (!context.mounted) return;
    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Heat Warning Settings'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Temp threshold: ${tempThresh.toStringAsFixed(0)}°C'),
                  Slider(
                    value: tempThresh,
                    min: 18,
                    max: 38,
                    divisions: 20,
                    onChanged: (v) => setState(() => tempThresh = v),
                  ),
                  Text(
                      'Feels-like threshold: ${apparentThresh.toStringAsFixed(0)}°C'),
                  Slider(
                    value: apparentThresh,
                    min: 18,
                    max: 42,
                    divisions: 24,
                    onChanged: (v) => setState(() => apparentThresh = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Use GPS location'),
                    value: useGps,
                    onChanged: (v) => setState(() => useGps = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Send Heat Notifications'),
                    value: alerts,
                    onChanged: (v) => setState(() => alerts = v),
                  ),
                  TextField(
                    controller: cityCtrl,
                    decoration: const InputDecoration(labelText: 'Fallback City'),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final nextCity = cityCtrl.text.trim();
                  double lat = settings.savedLat;
                  double lon = settings.savedLon;
                  String resolvedName = nextCity;
                  if (nextCity.isNotEmpty &&
                      nextCity.toLowerCase() !=
                          settings.savedCityName.toLowerCase()) {
                    final geo = await ref
                        .read(heatServiceProvider)
                        .geocodeCity(nextCity);
                    if (geo != null) {
                      lat = geo.lat;
                      lon = geo.lon;
                      resolvedName = geo.name;
                    }
                  }
                  await ref.read(databaseProvider).updateHeatSettings(
                        HeatSettingsCompanion(
                          tempThresholdC: Value(tempThresh),
                          apparentTempThresholdC: Value(apparentThresh),
                          useGps: Value(useGps),
                          alertsEnabled: Value(alerts),
                          savedCityName: Value(resolvedName),
                          savedLat: Value(lat),
                          savedLon: Value(lon),
                        ),
                      );
                  ref.invalidate(currentHeatProvider);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      );
    } finally {
      cityCtrl.dispose();
    }
  }
}
