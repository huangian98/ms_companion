import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/security/security_service.dart';
import '../../core/security/vault_crypto_service.dart';
import '../../core/theme/ui_components.dart';
import 'report_service.dart';

class ReportsAndSettingsScreen extends ConsumerStatefulWidget {
  const ReportsAndSettingsScreen({super.key});

  @override
  ConsumerState<ReportsAndSettingsScreen> createState() =>
      _ReportsAndSettingsScreenState();
}

class _ReportsAndSettingsScreenState
    extends ConsumerState<ReportsAndSettingsScreen> {
  bool _lockEnabled = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _loadLockState();
  }

  Future<void> _loadLockState() async {
    final enabled = await ref.read(securityServiceProvider).isLockEnabled();
    if (mounted) setState(() => _lockEnabled = enabled);
  }

  @override
  Widget build(BuildContext context) {
    final lowSpoon = ref.watch(lowSpoonModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Security')),
      body: AdaptiveContentContainer(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.picture_as_pdf_outlined),
                    title: const Text('Export Neurologist Visit Prep (PDF)'),
                    subtitle: const Text(
                        'Summarizes meds, adherence, symptom averages & flares'),
                    trailing: _busy
                        ? const CircularProgressIndicator()
                        : const Icon(Icons.share),
                    onTap: _busy ? null : _exportPdf,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.table_chart_outlined),
                    title: const Text('Export Symptom History (CSV)'),
                    subtitle: const Text('Spreadsheet-ready check-in logs'),
                    trailing: const Icon(Icons.share),
                    onTap: _busy ? null : _exportCsv,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Low-Spoon / Flare Mode'),
                    subtitle: const Text(
                        'High-contrast dark theme & oversized tap targets'),
                    value: lowSpoon,
                    onChanged: (v) =>
                        ref.read(lowSpoonModeProvider.notifier).set(v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('PIN / Biometric App Lock'),
                    subtitle: const Text(
                        'Require authentication when opening the app'),
                    value: _lockEnabled,
                    onChanged: _toggleLock,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeading(
                      title: 'Encryption & Privacy Status',
                      icon: Icons.verified_user_outlined,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Database: SQLCipher AES-256 (cipher_memory_security & secure_delete active)\n'
                      '• Health Vault Files: Authenticated AES-256-GCM with HKDF-SHA256 per-file keys\n'
                      '• Key Storage: Device-only iOS Keychain / Android Keystore (cloud backup disabled)\n'
                      '• App Lock PIN: 210,000-iteration PBKDF2-HMAC-SHA256 with persistent lockout',
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _rotateDatabaseKey,
                      icon: const Icon(Icons.key_outlined),
                      label: const Text('Rotate Database Encryption Key'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.support_outlined),
                title: const Text('Assistance & Resources'),
                subtitle: const Text(
                    'MS organizations, helplines, financial aid & saved links'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/resources'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleLock(bool enable) async {
    final sec = ref.read(securityServiceProvider);
    if (enable) {
      final pinCtrl = TextEditingController();
      bool? saved;
      try {
        saved = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Set App Lock PIN'),
            content: TextField(
              controller: pinCtrl,
              keyboardType: TextInputType.number,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Enter 4+ digit PIN'),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel')),
              FilledButton(
                onPressed: () =>
                    Navigator.pop(ctx, pinCtrl.text.trim().length >= 4),
                child: const Text('Enable'),
              ),
            ],
          ),
        );
        if (saved == true) {
          await sec.setPin(pinCtrl.text.trim());
          setState(() => _lockEnabled = true);
        }
      } finally {
        pinCtrl.dispose();
      }
    } else {
      await sec.clearPin();
      setState(() => _lockEnabled = false);
    }
  }

  Future<void> _rotateDatabaseKey() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rotate Database Key?'),
        content: const Text(
          'Re-encrypts your on-device database with a brand-new 256-bit key stored in your device Keychain/Keystore.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Rotate Key'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _busy = true);
    try {
      final newKey = SecurityService.generateHexKey();
      await ref.read(databaseProvider).rekeyDatabase(newKey);
      await ref.read(securityServiceProvider).saveDatabaseKey(newKey);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Database re-encrypted with a fresh 256-bit key.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportPdf() async {
    setState(() => _busy = true);
    File? tempFile;
    try {
      final db = ref.read(databaseProvider);
      final profile = await db.getProfile();
      final meds = await db.getAllMedications();
      final logs = await db.watchRecentMedicationLogs(limit: 100).first;
      final checkIns = await db.watchRecentCheckIns(limit: 90).first;
      final flares = await db.watchFlareLogs().first;
      final exercises = await db.watchExerciseLogs(limit: 90).first;
      final cogTests = await db.watchCognitiveTests(limit: 30).first;
      final mfis = await db.watchMfisCheckIns(limit: 30).first;
      final moodScreenings = await db.watchMoodScreenings(limit: 30).first;

      final bytes = await ReportService.buildNeurologistVisitPdf(
        profile: profile,
        medications: meds,
        medLogs: logs,
        checkIns: checkIns,
        flares: flares,
        exerciseLogs: exercises,
        cognitiveTests: cogTests,
        mfisCheckIns: mfis,
        moodScreenings: moodScreenings,
      );
      tempFile = await ReportService.writeTempFile(
          'ms_neurologist_visit_prep.pdf', bytes);
      await SharePlus.instance
          .share(ShareParams(files: [XFile(tempFile.path)]));
    } finally {
      if (tempFile != null) {
        await VaultCryptoService.secureDeleteFile(tempFile);
      }
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportCsv() async {
    setState(() => _busy = true);
    File? tempFile;
    try {
      final db = ref.read(databaseProvider);
      final checkIns = await db.watchRecentCheckIns(limit: 365).first;
      final csvText = ReportService.buildCheckInsCsv(checkIns);
      tempFile = await ReportService.writeTempFile(
          'ms_symptom_history.csv', utf8.encode(csvText));
      await SharePlus.instance
          .share(ShareParams(files: [XFile(tempFile.path)]));
    } finally {
      if (tempFile != null) {
        await VaultCryptoService.secureDeleteFile(tempFile);
      }
      if (mounted) setState(() => _busy = false);
    }
  }
}
