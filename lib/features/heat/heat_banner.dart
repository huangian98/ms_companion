import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import 'heat_service.dart';

final heatServiceProvider = Provider<HeatService>((ref) {
  final service = HeatService();
  ref.onDispose(service.dispose);
  return service;
});

final currentHeatProvider = FutureProvider<HeatWeatherSnapshot>((ref) async {
  final db = ref.watch(databaseProvider);
  final settings = await db.getHeatSettings();
  final snapshot = await ref.read(heatServiceProvider).fetchCurrentWeather(settings);
  if (settings.alertsEnabled) {
    if (snapshot.isWarning) {
      await ref.read(notificationServiceProvider).showHeatAlert(
            title: "Heat Warning (Uhthoff's Alert)",
            body: snapshot.reason,
          );
    } else if (snapshot.hasAdvanceHeatWarning) {
      final profile = await db.getProfile();
      await ref.read(notificationServiceProvider).showAdvanceHeatAlert(
            title: 'Advance Heat Warning (Next 5 Days)',
            body: snapshot.buildAdvanceWarningSummary(profile.tempUnit),
          );
    }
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
        final hasAdvanceWarn = snap.hasAdvanceHeatWarning;
        final scheme = Theme.of(context).colorScheme;
        final bgColor = isWarn
            ? scheme.errorContainer
            : hasAdvanceWarn
                ? scheme.secondaryContainer.withValues(alpha: 0.72)
                : scheme.primaryContainer.withValues(alpha: 0.42);
        final fgColor = isWarn
            ? scheme.onErrorContainer
            : hasAdvanceWarn
                ? scheme.onSecondaryContainer
                : scheme.onSurface;
        final badgeBg = isWarn
            ? scheme.error.withValues(alpha: 0.16)
            : hasAdvanceWarn
                ? scheme.secondary.withValues(alpha: 0.18)
                : scheme.primary.withValues(alpha: 0.14);
        final badgeFg = isWarn
            ? scheme.onErrorContainer
            : hasAdvanceWarn
                ? scheme.onSecondaryContainer
                : scheme.primary;
        final borderColor = isWarn
            ? scheme.error.withValues(alpha: 0.5)
            : hasAdvanceWarn
                ? scheme.secondary.withValues(alpha: 0.55)
                : scheme.primary.withValues(alpha: 0.25);

        return Card(
          color: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: borderColor),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconBadge(
                      icon: isWarn
                          ? Icons.warning_amber_rounded
                          : hasAdvanceWarn
                              ? Icons.event_note_outlined
                              : Icons.wb_sunny_outlined,
                      size: 36,
                      iconSize: 19,
                      borderRadius: 10,
                      backgroundColor: badgeBg,
                      iconColor: badgeFg,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isWarn
                            ? "Heat Warning: ${HeatWeatherSnapshot.formatTemp(snap.tempC, unit)}"
                            : "Heat Risk Low: ${HeatWeatherSnapshot.formatTemp(snap.tempC, unit)}",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: fgColor, fontWeight: FontWeight.w700),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh Weather',
                      onPressed: () => ref.invalidate(currentHeatProvider),
                      icon: Icon(Icons.refresh, color: fgColor),
                    ),
                    IconButton(
                      tooltip: 'Heat Settings',
                      onPressed: () => _showHeatSettingsDialog(context, ref),
                      icon: Icon(Icons.tune, color: fgColor),
                    ),
                  ],
                ),
                if (snap.locationLabel.isNotEmpty) ...[
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 15, color: fgColor),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          snap.locationLabel,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: fgColor),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  'Feels like ${HeatWeatherSnapshot.formatTemp(snap.apparentTempC, unit)} • Humidity ${snap.humidityPercent}%',
                  style: TextStyle(color: fgColor),
                ),
                const SizedBox(height: 4),
                Text(snap.reason, style: TextStyle(color: fgColor)),
                if (snap.upcomingDays.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _FiveDayHeatOutlook(
                    snapshot: snap,
                    unit: unit,
                    foregroundColor: fgColor,
                  ),
                ],
                if (isWarn || hasAdvanceWarn) ...[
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
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (_) => _HeatSettingsDialog(initialSettings: settings),
    );
  }
}

class _FiveDayHeatOutlook extends StatelessWidget {
  const _FiveDayHeatOutlook({
    required this.snapshot,
    required this.unit,
    required this.foregroundColor,
  });

  final HeatWeatherSnapshot snapshot;
  final String unit;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final days = snapshot.upcomingDays;
    final hotCount = snapshot.upcomingHighHeatDays.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (snapshot.hasAdvanceHeatWarning) ...[
          MetricPill(
            icon: Icons.calendar_today_outlined,
            label: '$hotCount hot day(s) in next ${days.length}d',
            backgroundColor: scheme.errorContainer,
            foregroundColor: scheme.onErrorContainer,
            borderColor: scheme.error.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 6),
          Text(
            snapshot.buildAdvanceWarningSummary(unit),
            style: textTheme.bodySmall?.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ] else
          Text(
            '5-Day Heat Outlook • All comfortable',
            style: textTheme.labelMedium?.copyWith(color: foregroundColor),
          ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < days.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == days.length - 1 ? 0 : 6),
                  child: _ForecastDayTile(day: days[i], unit: unit),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _ForecastDayTile extends StatelessWidget {
  const _ForecastDayTile({
    required this.day,
    required this.unit,
  });

  final HeatForecastDay day;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isHot = day.isHighHeat;
    final fg = isHot ? scheme.onErrorContainer : scheme.onSurface;
    final bg = isHot
        ? scheme.errorContainer
        : scheme.surface.withValues(alpha: 0.72);
    final border = isHot
        ? scheme.error.withValues(alpha: 0.65)
        : scheme.outlineVariant.withValues(alpha: 0.5);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            day.shortLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Icon(
            isHot
                ? Icons.local_fire_department_outlined
                : Icons.check_circle_outline,
            size: 15,
            color: fg,
          ),
          const SizedBox(height: 3),
          Text(
            HeatWeatherSnapshot.formatWholeTemp(day.maxTempC, unit),
            maxLines: 1,
            style: textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: isHot ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatSettingsDialog extends ConsumerStatefulWidget {
  const _HeatSettingsDialog({required this.initialSettings});

  final HeatSetting initialSettings;

  @override
  ConsumerState<_HeatSettingsDialog> createState() =>
      _HeatSettingsDialogState();
}

class _HeatSettingsDialogState extends ConsumerState<_HeatSettingsDialog> {
  late double _tempThresh;
  late double _apparentThresh;
  late bool _useGps;
  late bool _alerts;
  late final TextEditingController _cityCtrl;

  GeocodedCity? _selectedCity;
  List<GeocodedCity> _searchResults = const [];
  bool _searching = false;
  bool _saving = false;
  bool _gpsToggledByUser = false;
  String? _cityError;

  @override
  void initState() {
    super.initState();
    _tempThresh = widget.initialSettings.tempThresholdC.clamp(18.0, 38.0);
    _apparentThresh =
        widget.initialSettings.apparentTempThresholdC.clamp(18.0, 42.0);
    _useGps = widget.initialSettings.useGps;
    _alerts = widget.initialSettings.alertsEnabled;
    _cityCtrl = TextEditingController(text: widget.initialSettings.savedCityName);
  }

  @override
  void dispose() {
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _searchCities() async {
    final query = _cityCtrl.text.trim();
    if (query.isEmpty || _searching) return;

    setState(() {
      _searching = true;
      _cityError = null;
    });

    final results = await ref.read(heatServiceProvider).searchCities(query);
    if (!mounted) return;

    setState(() {
      _searching = false;
      _searchResults = results;
      if (results.isEmpty) {
        _cityError =
            'No matching city found. Try "City, Country" (e.g. "Melbourne, Australia").';
      } else {
        _selectedCity = results.first;
        _cityCtrl.text = results.first.displayName;
        if (!_gpsToggledByUser) {
          _useGps = false;
        }
      }
    });
  }

  void _selectCandidate(GeocodedCity city) {
    setState(() {
      _selectedCity = city;
      _cityCtrl.text = city.displayName;
      _cityError = null;
      if (!_gpsToggledByUser) {
        _useGps = false;
      }
    });
  }

  Future<void> _save() async {
    if (_saving) return;

    final initial = widget.initialSettings;
    final nextCity = _cityCtrl.text.trim();
    double lat = initial.savedLat;
    double lon = initial.savedLon;
    String resolvedName = initial.savedCityName;
    bool nextUseGps = _useGps;

    final cityChanged = nextCity.isNotEmpty &&
        nextCity.toLowerCase() != initial.savedCityName.toLowerCase();

    if (nextCity.isEmpty && !nextUseGps) {
      setState(() {
        _cityError = 'Enter a fallback city or enable GPS.';
      });
      return;
    }

    setState(() {
      _saving = true;
      _cityError = null;
    });

    if (_selectedCity != null &&
        _selectedCity!.displayName.toLowerCase() == nextCity.toLowerCase()) {
      lat = _selectedCity!.lat;
      lon = _selectedCity!.lon;
      resolvedName = _selectedCity!.displayName;
      if (cityChanged && !_gpsToggledByUser && initial.useGps) {
        nextUseGps = false;
      }
    } else if (cityChanged) {
      final geo = await ref.read(heatServiceProvider).geocodeCity(nextCity);
      if (!mounted) return;
      if (geo == null) {
        setState(() {
          _saving = false;
          _cityError =
              'Could not find "$nextCity". Tap Search or use "City, Country".';
        });
        return;
      }
      lat = geo.lat;
      lon = geo.lon;
      resolvedName = geo.name;
      if (!_gpsToggledByUser && initial.useGps) {
        nextUseGps = false;
      }
    }

    await ref.read(databaseProvider).updateHeatSettings(
          HeatSettingsCompanion(
            tempThresholdC: Value(_tempThresh),
            apparentTempThresholdC: Value(_apparentThresh),
            useGps: Value(nextUseGps),
            alertsEnabled: Value(_alerts),
            savedCityName: Value(resolvedName),
            savedLat: Value(lat),
            savedLon: Value(lon),
          ),
        );
    if (!mounted) return;

    ref.invalidate(currentHeatProvider);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Heat Warning Settings'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Temp threshold: ${_tempThresh.toStringAsFixed(0)}°C'),
            Slider(
              value: _tempThresh,
              min: 18,
              max: 38,
              divisions: 20,
              onChanged: (v) => setState(() => _tempThresh = v),
            ),
            Text(
              'Feels-like threshold: ${_apparentThresh.toStringAsFixed(0)}°C',
            ),
            Slider(
              value: _apparentThresh,
              min: 18,
              max: 42,
              divisions: 24,
              onChanged: (v) => setState(() => _apparentThresh = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Use GPS location'),
              subtitle: Text(
                _useGps
                    ? 'Uses device location when available'
                    : 'Uses saved fallback city below',
              ),
              value: _useGps,
              onChanged: (v) => setState(() {
                _useGps = v;
                _gpsToggledByUser = true;
              }),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Send Heat Notifications'),
              value: _alerts,
              onChanged: (v) => setState(() => _alerts = v),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _cityCtrl,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _searchCities(),
              onChanged: (_) => setState(() {
                _selectedCity = null;
                _cityError = null;
              }),
              decoration: InputDecoration(
                labelText: 'Fallback City',
                hintText: 'e.g. Melbourne, Australia',
                errorText: _cityError,
                errorMaxLines: 2,
                suffixIcon: _searching
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : IconButton(
                        tooltip: 'Search City',
                        icon: const Icon(Icons.search),
                        onPressed: _searchCities,
                      ),
              ),
            ),
            if (_searchResults.length > 1) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _searchResults.take(5).map((city) {
                  final selected = _selectedCity == city;
                  return ChoiceChip(
                    label: Text(city.displayName),
                    selected: selected,
                    onSelected: (_) => _selectCandidate(city),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}
