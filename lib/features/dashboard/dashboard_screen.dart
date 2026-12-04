import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../heat/heat_banner.dart';
import '../medications/medications_screen.dart';
import '../pacing/pacing_widget.dart';
import '../symptoms/symptoms_screen.dart';
import '../vault/vault_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);
    final profile = ref.watch(profileStreamProvider).value;
    final meds = ref.watch(activeMedicationsProvider).value ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('MS Companion'),
        actions: [
          IconButton(
            tooltip: lowSpoon ? 'Exit Low-Spoon Mode' : 'Low-Spoon / Flare Mode',
            onPressed: () => ref.read(lowSpoonModeProvider.notifier).toggle(),
            icon: Icon(
              lowSpoon ? Icons.visibility : Icons.contrast,
            ),
          ),
          IconButton(
            tooltip: 'Emergency Medical Card',
            onPressed: () => showEmergencyCardDialog(context, profile),
            icon: const Icon(Icons.medical_information_outlined),
          ),
          IconButton(
            tooltip: 'Reports & Security',
            onPressed: () => context.push('/reports'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const HeatBanner(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => showQuickCheckInSheet(context, ref),
              icon: const Icon(Icons.bolt),
              label: const Text('1-Tap Symptom & Wellbeing Check-In'),
            ),
          ),
          const SizedBox(height: 12),
          const PacingCard(),
          if (!lowSpoon) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.medication_outlined),
                title: const Text('Active Medications'),
                subtitle: Text(
                  meds.isEmpty
                      ? 'Tap to add your DMT or daily medications'
                      : '${meds.length} active medication(s)',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/meds'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
