import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/notifications/notification_service.dart';
import '../../core/providers.dart';
import '../../core/theme/ui_components.dart';
import 'medication_logic.dart';

final activeMedicationsProvider = StreamProvider<List<Medication>>((ref) {
  return ref.watch(databaseProvider).watchActiveMedications();
});

final recentMedicationLogsProvider = StreamProvider<List<MedicationLog>>((ref) {
  return ref.watch(databaseProvider).watchRecentMedicationLogs(limit: 30);
});

class MedicationsScreen extends ConsumerWidget {
  const MedicationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medsAsync = ref.watch(activeMedicationsProvider);
    final logsAsync = ref.watch(recentMedicationLogsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Medicine Tracker'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMedicationFormDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add Med'),
      ),
      body: medsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error loading meds: $e')),
        data: (meds) {
          final logs = logsAsync.value ?? [];
          return FoldableTwoPane(
            startFlex: 6,
            endFlex: 5,
            startChildren: [
              if (meds.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        IconBadge(icon: Icons.medication_outlined),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No medications added yet.\nTap "Add Med" to track DMTs, injections, infusions, or daily symptom meds.',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...meds.map(
                  (med) => Padding(
                    key: ValueKey(med.id),
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MedicationCard(
                      medication: med,
                      recentLogs: logs
                          .where((l) => l.medicationId == med.id)
                          .toList(),
                      onEdit: () => _showMedicationFormDialog(
                        context,
                        ref,
                        existing: med,
                      ),
                    ),
                  ),
                ),
            ],
            endChildren: [
              const SectionHeading(
                title: 'Recent Dose History',
                icon: Icons.history,
              ),
              const SizedBox(height: 8),
              if (logs.isEmpty)
                const Text('No doses logged yet.')
              else
                ...logs.take(12).map((log) {
                  final medName = meds
                          .where((m) => m.id == log.medicationId)
                          .map((m) => m.name)
                          .firstOrNull ??
                      'Medication #${log.medicationId}';
                  return ListTile(
                    dense: true,
                    leading: Icon(
                      log.status == 'taken'
                          ? Icons.check_circle
                          : Icons.cancel_outlined,
                      color: log.status == 'taken'
                          ? Colors.teal
                          : Colors.orange,
                    ),
                    title: Text('$medName — ${log.status.toUpperCase()}'),
                    subtitle: Text(
                      '${DateFormat.MMMd().add_jm().format(log.loggedAt)}'
                      '${log.injectionSite != null ? ' • Site: ${log.injectionSite}' : ''}',
                    ),
                    trailing: IconButton(
                      tooltip: 'Delete dose entry',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref
                          .read(databaseProvider)
                          .deleteMedicationLog(log.id),
                    ),
                  );
                }),
              const SizedBox(height: 80),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showMedicationFormDialog(
    BuildContext context,
    WidgetRef ref, {
    Medication? existing,
  }) async {
    final isEdit = existing != null;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final dosageCtrl = TextEditingController(text: existing?.dosage ?? '');
    final intervalCtrl = TextEditingController(
      text: (existing?.intervalDays ?? 14).toString(),
    );
    final remainingCtrl = TextEditingController(
      text: existing?.remainingAmount?.toString() ?? '',
    );
    final thresholdCtrl = TextEditingController(
      text: (existing?.refillThreshold ?? 5).toString(),
    );
    String category = existing?.category ?? 'pill';
    String scheduleType = existing?.scheduleType ?? 'daily';
    bool trackSite = existing?.trackInjectionSite ?? false;

    final parsedTimes = existing != null
        ? MedicationLogic.parseReminderTimes(existing.reminderTime)
            .map((t) => TimeOfDay(hour: t.hour, minute: t.minute))
            .toList()
        : <TimeOfDay>[];
    TimeOfDay reminder =
        parsedTimes.isNotEmpty ? parsedTimes.first : const TimeOfDay(hour: 8, minute: 0);
    final List<TimeOfDay> multiReminders = parsedTimes.isNotEmpty
        ? parsedTimes
        : [
            const TimeOfDay(hour: 8, minute: 0),
            const TimeOfDay(hour: 20, minute: 0),
          ];

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: Text(isEdit ? 'Edit Medication' : 'Add Medication'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Medication Name'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: dosageCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Dosage (e.g. 240mg, 40mg/mL)',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: const [
                    DropdownMenuItem(value: 'pill', child: Text('Daily / Oral Pill')),
                    DropdownMenuItem(value: 'injection', child: Text('Injection')),
                    DropdownMenuItem(value: 'infusion', child: Text('Infusion')),
                    DropdownMenuItem(value: 'prn', child: Text('PRN (As Needed)')),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() {
                      category = v;
                      if (v == 'injection') trackSite = true;
                      if (v == 'prn') scheduleType = 'prn';
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: scheduleType,
                  decoration: const InputDecoration(labelText: 'Schedule'),
                  items: const [
                    DropdownMenuItem(value: 'daily', child: Text('Daily')),
                    DropdownMenuItem(
                        value: 'multiple_daily',
                        child: Text('Multiple Times Daily')),
                    DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                    DropdownMenuItem(
                        value: 'interval_days', child: Text('Every N Days')),
                    DropdownMenuItem(value: 'monthly', child: Text('Monthly / 28d')),
                    DropdownMenuItem(value: 'prn', child: Text('As Needed (PRN)')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => scheduleType = v);
                  },
                ),
                if (scheduleType == 'interval_days') ...[
                  const SizedBox(height: 8),
                  TextField(
                    controller: intervalCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Interval (days)'),
                  ),
                ],
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Track Injection Site Rotation'),
                  value: trackSite,
                  onChanged: (v) => setState(() => trackSite = v),
                ),
                if (scheduleType == 'multiple_daily') ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Daily Reminder Times (${multiReminders.length}x/day)',
                      style: Theme.of(ctx).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      for (var i = 0; i < multiReminders.length; i++)
                        InputChip(
                          label: Text(multiReminders[i].format(ctx)),
                          onDeleted: multiReminders.length > 1
                              ? () => setState(() => multiReminders.removeAt(i))
                              : null,
                        ),
                      ActionChip(
                        avatar: const Icon(Icons.add, size: 18),
                        label: const Text('Add Time'),
                        onPressed: () async {
                          final picked = await showTimePicker(
                            context: ctx,
                            initialTime: const TimeOfDay(hour: 14, minute: 0),
                          );
                          if (picked != null) {
                            setState(() {
                              final exists = multiReminders.any((t) =>
                                  t.hour == picked.hour &&
                                  t.minute == picked.minute);
                              if (!exists) {
                                multiReminders.add(picked);
                                multiReminders.sort((a, b) {
                                  final cmp = a.hour.compareTo(b.hour);
                                  return cmp != 0
                                      ? cmp
                                      : a.minute.compareTo(b.minute);
                                });
                              }
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ] else if (scheduleType != 'prn') ...[
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Reminder Time: ${reminder.format(ctx)}'),
                    trailing: const Icon(Icons.access_time),
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: ctx,
                        initialTime: reminder,
                      );
                      if (picked != null) setState(() => reminder = picked);
                    },
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: remainingCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Amount Left',
                          hintText: 'e.g. 30',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: thresholdCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Refill Alert At',
                          hintText: 'e.g. 5',
                        ),
                      ),
                    ),
                  ],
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
                final name = nameCtrl.text.trim();
                if (name.isEmpty) return;
                String formatTime(TimeOfDay t) =>
                    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
                final timeStr = scheduleType == 'multiple_daily'
                    ? multiReminders.map(formatTime).join(',')
                    : formatTime(reminder);
                final interval = int.tryParse(intervalCtrl.text.trim()) ?? 1;
                final nextDue = MedicationLogic.computeNextDue(
                  scheduleType: scheduleType,
                  intervalDays: interval,
                  reminderTime: timeStr,
                );
                final remaining = int.tryParse(remainingCtrl.text.trim());
                final threshold = remaining != null
                    ? int.tryParse(thresholdCtrl.text.trim())
                    : null;
                final db = ref.read(databaseProvider);
                final dosageText = dosageCtrl.text.trim().isEmpty
                    ? 'As prescribed'
                    : dosageCtrl.text.trim();
                final int medId;
                if (isEdit) {
                  medId = existing.id;
                  await db.updateMedication(
                    medId,
                    MedicationsCompanion(
                      name: Value(name),
                      category: Value(category),
                      dosage: Value(dosageText),
                      scheduleType: Value(scheduleType),
                      intervalDays: Value(interval),
                      reminderTime: Value(timeStr),
                      trackInjectionSite: Value(trackSite),
                      nextDueAt: Value(nextDue),
                      remainingAmount: Value(remaining),
                      refillThreshold: Value(threshold),
                    ),
                  );
                } else {
                  medId = await db.addMedication(
                    MedicationsCompanion.insert(
                      name: name,
                      category: category,
                      dosage: dosageText,
                      scheduleType: scheduleType,
                      intervalDays: Value(interval),
                      reminderTime: Value(timeStr),
                      trackInjectionSite: Value(trackSite),
                      nextDueAt: Value(nextDue),
                      remainingAmount: Value(remaining),
                      refillThreshold: Value(threshold),
                    ),
                  );
                }
                if (nextDue != null) {
                  await ref
                      .read(notificationServiceProvider)
                      .scheduleMedicationReminder(
                        id: medId,
                        title: 'Medication Due: $name',
                        body: dosageText,
                        scheduledAt: nextDue,
                      );
                } else {
                  await ref
                      .read(notificationServiceProvider)
                      .cancelReminder(medId);
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
      );
    } finally {
      nameCtrl.dispose();
      dosageCtrl.dispose();
      intervalCtrl.dispose();
      remainingCtrl.dispose();
      thresholdCtrl.dispose();
    }
  }
}

class _MedicationCard extends ConsumerStatefulWidget {
  const _MedicationCard({
    required this.medication,
    required this.recentLogs,
    required this.onEdit,
  });

  final Medication medication;
  final List<MedicationLog> recentLogs;
  final VoidCallback onEdit;

  @override
  ConsumerState<_MedicationCard> createState() => _MedicationCardState();
}

class _MedicationCardState extends ConsumerState<_MedicationCard> {
  bool _loggingDose = false;

  Medication get medication => widget.medication;

  @override
  Widget build(BuildContext context) {
    final recommendedSite = medication.trackInjectionSite
        ? MedicationLogic.recommendNextInjectionSite(widget.recentLogs)
        : null;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    medication.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(label: Text(medication.category.toUpperCase())),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${medication.dosage} • ${MedicationLogic.formatScheduleLabel(medication.scheduleType, medication.reminderTime)}',
            ),
            if (medication.nextDueAt != null)
              Text(
                'Next due: ${DateFormat.MMMd().add_jm().format(medication.nextDueAt!)}',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            if (medication.remainingAmount != null) ...[
              const SizedBox(height: 4),
              Builder(
                builder: (context) {
                  final isLow = MedicationLogic.shouldNotifyRefill(
                    medication.remainingAmount,
                    medication.refillThreshold,
                  );
                  return Text(
                    isLow
                        ? 'Supply low: ${medication.remainingAmount} left — time to get more!'
                        : 'Remaining: ${medication.remainingAmount} left'
                            '${medication.refillThreshold != null ? ' (alert at ${medication.refillThreshold})' : ''}',
                    style: TextStyle(
                      color: isLow
                          ? Theme.of(context).colorScheme.error
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: isLow ? FontWeight.w600 : FontWeight.normal,
                    ),
                  );
                },
              ),
            ],
            if (recommendedSite != null) ...[
              const SizedBox(height: 6),
              Text(
                'Suggested site: $recommendedSite',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: _loggingDose
                      ? null
                      : () => _logDose(
                          taken: true,
                          suggestedSite: recommendedSite,
                        ),
                  icon: const Icon(Icons.check),
                  label: const Text('Take'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _loggingDose ? null : () => _logDose(taken: false),
                  child: const Text('Skip'),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Edit medication',
                  onPressed: _loggingDose ? null : widget.onEdit,
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  tooltip: 'Update supply / refill alert',
                  onPressed: _loggingDose
                      ? null
                      : () => _showRefillDialog(context, ref),
                  icon: const Icon(Icons.inventory_2_outlined),
                ),
                IconButton(
                  tooltip: 'Delete medication',
                  onPressed: _loggingDose
                      ? null
                      : () async {
                          await ref
                              .read(notificationServiceProvider)
                              .cancelReminder(medication.id);
                          await ref
                              .read(databaseProvider)
                              .deleteMedication(medication.id);
                        },
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _logDose({required bool taken, String? suggestedSite}) async {
    if (_loggingDose) return;
    setState(() => _loggingDose = true);
    final database = ref.read(databaseProvider);
    final notifications = ref.read(notificationServiceProvider);
    final medicationId = medication.id;
    try {
      String? site;
      if (taken && medication.trackInjectionSite) {
        site = await showDialog<String>(
          context: context,
          builder: (ctx) => SimpleDialog(
            title: const Text('Select Injection Site'),
            children: injectionSiteZones.map((zone) {
              final recommended = zone == suggestedSite;
              return SimpleDialogOption(
                onPressed: () => Navigator.pop(ctx, zone),
                child: Text(
                  recommended ? '$zone (Recommended)' : zone,
                  style: TextStyle(
                    fontWeight: recommended
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              );
            }).toList(),
          ),
        );
        if (site == null || !mounted) return;
      }

      final result = await database.recordMedicationDose(
        medicationId: medicationId,
        taken: taken,
        loggedAt: DateTime.now(),
        injectionSite: site,
      );
      await _syncDoseReminder(database, notifications, medicationId);
      if (result.refillDue) {
        final saved = result.medication;
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Low supply: ${saved.name} has ${saved.remainingAmount} left. Time to get more!',
              ),
            ),
          );
        }
        try {
          await notifications.showRefillAlert(
            medId: medicationId,
            medName: saved.name,
            remaining: saved.remainingAmount!,
          );
        } catch (_) {
          // The in-app refill notice still applies if notifications are unavailable.
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save the dose.')),
        );
      }
    } finally {
      if (mounted) setState(() => _loggingDose = false);
    }
  }

  Future<void> _syncDoseReminder(
    AppDatabase database,
    NotificationService notifications,
    int medicationId,
  ) async {
    try {
      final current = await database.getMedication(medicationId);
      final due = current?.nextDueAt;
      if (current == null || !current.isActive || due == null) {
        await notifications.cancelReminder(medicationId);
      } else {
        await notifications.scheduleMedicationReminder(
          id: medicationId,
          title: 'Medication Due: ${current.name}',
          body: current.dosage,
          scheduledAt: due,
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Dose saved. Could not update its reminder.'),
          action: SnackBarAction(
            label: 'Retry',
            onPressed: () =>
                _syncDoseReminder(database, notifications, medicationId),
          ),
        ),
      );
    }
  }

  Future<void> _showRefillDialog(BuildContext context, WidgetRef ref) async {
    final amountCtrl = TextEditingController(
      text: medication.remainingAmount?.toString() ?? '',
    );
    final threshCtrl = TextEditingController(
      text: (medication.refillThreshold ?? 5).toString(),
    );

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Supply & Refill Alert: ${medication.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount Left (leave blank to disable)',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: threshCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Notify When Left <=',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final amount = int.tryParse(amountCtrl.text.trim());
                final thresh =
                    amount != null ? int.tryParse(threshCtrl.text.trim()) : null;
                await ref.read(databaseProvider).updateMedication(
                      medication.id,
                      MedicationsCompanion(
                        remainingAmount: Value(amount),
                        refillThreshold: Value(thresh),
                      ),
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    } finally {
      amountCtrl.dispose();
      threshCtrl.dispose();
    }
  }
}
