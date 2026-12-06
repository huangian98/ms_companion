import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';
import '../../core/security/health_file_storage.dart';
import '../../core/security/vault_crypto_service.dart';
import '../../core/theme/ui_components.dart';

final careTeamProvider = StreamProvider<List<CareTeamMember>>((ref) {
  return ref.watch(databaseProvider).watchCareTeam();
});

final vaultDocsProvider = StreamProvider<List<VaultDocument>>((ref) {
  return ref.watch(databaseProvider).watchVaultDocuments();
});

final appointmentsProvider = StreamProvider<List<Appointment>>((ref) {
  return ref.watch(databaseProvider).watchAppointments();
});

class VaultScreen extends ConsumerWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileStreamProvider).value;
    final careTeam = ref.watch(careTeamProvider).value ?? [];
    final docs = ref.watch(vaultDocsProvider).value ?? [];
    final appts = ref.watch(appointmentsProvider).value ?? [];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Health Vault & Care'),
          actions: [
            IconButton(
              tooltip: 'Emergency Medical Card',
              onPressed: () => showEmergencyCardDialog(context, profile),
              icon: const Icon(Icons.medical_information_outlined),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Profile & Team'),
              Tab(text: 'MRI & Labs'),
              Tab(text: 'Appointments'),
            ],
          ),
        ),
        body: AdaptiveContentContainer(
          maxWidth: 840,
          child: TabBarView(
            children: [
              _ProfileAndTeamTab(profile: profile, careTeam: careTeam),
              _DocumentsTab(docs: docs),
              _AppointmentsTab(appointments: appts),
            ],
          ),
        ),
      ),
    );
  }
}

void showEmergencyCardDialog(BuildContext context, HealthProfile? profile) {
  final scheme = Theme.of(context).colorScheme;
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          IconBadge(
            icon: Icons.emergency,
            size: 36,
            iconSize: 20,
            backgroundColor: scheme.errorContainer,
            iconColor: scheme.onErrorContainer,
          ),
          const SizedBox(width: 10),
          const Expanded(child: Text('Emergency Medical ID')),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Name: ${profile?.fullName.isNotEmpty == true ? profile!.fullName : "Not set"}'),
          Text('Condition: Multiple Sclerosis (${profile?.msType ?? "RRMS"})'),
          Text('Blood Type: ${profile?.bloodType.isNotEmpty == true ? profile!.bloodType : "Not set"}'),
          Text('Allergies: ${profile?.allergies.isNotEmpty == true ? profile!.allergies : "None listed"}'),
          const Divider(height: 20),
          Text('Emergency Contact: ${profile?.emergencyContactName ?? ""}'),
          Text('Phone: ${profile?.emergencyContactPhone ?? ""}'),
          if (profile?.emergencyNotes.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Text('Notes: ${profile!.emergencyNotes}'),
          ],
        ],
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

class _ProfileAndTeamTab extends ConsumerWidget {
  const _ProfileAndTeamTab({required this.profile, required this.careTeam});

  final HealthProfile? profile;
  final List<CareTeamMember> careTeam;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(profile?.fullName.isNotEmpty == true
                ? profile!.fullName
                : 'Set up MS Profile'),
            subtitle: Text(
              'MS Type: ${profile?.msType ?? "RRMS"} • Unit: °${profile?.tempUnit ?? "C"} • Region: ${profile?.regionCode ?? "GLOBAL"}',
            ),
            trailing: const Icon(Icons.edit),
            onTap: () => _editProfile(context, ref, profile),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Care Team', style: Theme.of(context).textTheme.titleMedium),
            FilledButton.tonalIcon(
              onPressed: () => _addCareMember(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add Contact'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (careTeam.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Add your neurologist, MS nurse, GP, or pharmacy.'),
            ),
          )
        else
          ...careTeam.map((m) => Card(
                child: ListTile(
                  title: Text('${m.name} (${m.role})'),
                  subtitle: Text('${m.clinic} ${m.phone}'.trim()),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (m.phone.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.call),
                          onPressed: () =>
                              launchUrl(Uri(scheme: 'tel', path: m.phone)),
                        ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(databaseProvider)
                            .deleteCareTeamMember(m.id),
                      ),
                    ],
                  ),
                ),
              )),
      ],
    );
  }

  Future<void> _editProfile(
      BuildContext context, WidgetRef ref, HealthProfile? current) async {
    final nameCtrl = TextEditingController(text: current?.fullName ?? '');
    final allergyCtrl = TextEditingController(text: current?.allergies ?? '');
    final bloodCtrl = TextEditingController(text: current?.bloodType ?? '');
    final ecNameCtrl =
        TextEditingController(text: current?.emergencyContactName ?? '');
    final ecPhoneCtrl =
        TextEditingController(text: current?.emergencyContactPhone ?? '');
    String msType = current?.msType ?? 'RRMS';
    String unit = current?.tempUnit ?? 'C';
    String region = current?.regionCode ?? 'GLOBAL';

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Edit MS Profile'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(labelText: 'Full Name')),
                  DropdownButtonFormField<String>(
                    initialValue: msType,
                    decoration: const InputDecoration(labelText: 'MS Type'),
                    items: const [
                      DropdownMenuItem(value: 'RRMS', child: Text('RRMS')),
                      DropdownMenuItem(value: 'SPMS', child: Text('SPMS')),
                      DropdownMenuItem(value: 'PPMS', child: Text('PPMS')),
                      DropdownMenuItem(value: 'CIS', child: Text('CIS')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => msType = v);
                    },
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: unit,
                    decoration: const InputDecoration(labelText: 'Temp Unit'),
                    items: const [
                      DropdownMenuItem(value: 'C', child: Text('Celsius (°C)')),
                      DropdownMenuItem(value: 'F', child: Text('Fahrenheit (°F)')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => unit = v);
                    },
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: region,
                    decoration: const InputDecoration(labelText: 'Region'),
                    items: const [
                      DropdownMenuItem(value: 'GLOBAL', child: Text('Global')),
                      DropdownMenuItem(value: 'AU', child: Text('Australia')),
                      DropdownMenuItem(value: 'US', child: Text('United States')),
                      DropdownMenuItem(value: 'UK', child: Text('United Kingdom')),
                      DropdownMenuItem(value: 'CA', child: Text('Canada')),
                      DropdownMenuItem(value: 'EU', child: Text('Europe')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => region = v);
                    },
                  ),
                  TextField(
                      controller: bloodCtrl,
                      decoration: const InputDecoration(labelText: 'Blood Type')),
                  TextField(
                      controller: allergyCtrl,
                      decoration: const InputDecoration(labelText: 'Allergies')),
                  TextField(
                      controller: ecNameCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Emergency Contact')),
                  TextField(
                      controller: ecPhoneCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Emergency Phone')),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel')),
              FilledButton(
                onPressed: () async {
                  await ref.read(databaseProvider).updateProfile(
                        HealthProfilesCompanion(
                          fullName: Value(nameCtrl.text.trim()),
                          msType: Value(msType),
                          tempUnit: Value(unit),
                          regionCode: Value(region),
                          bloodType: Value(bloodCtrl.text.trim()),
                          allergies: Value(allergyCtrl.text.trim()),
                          emergencyContactName: Value(ecNameCtrl.text.trim()),
                          emergencyContactPhone: Value(ecPhoneCtrl.text.trim()),
                        ),
                      );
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
      allergyCtrl.dispose();
      bloodCtrl.dispose();
      ecNameCtrl.dispose();
      ecPhoneCtrl.dispose();
    }
  }

  Future<void> _addCareMember(BuildContext context, WidgetRef ref) async {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final clinicCtrl = TextEditingController();
    String role = 'neurologist';

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Add Care Team Contact'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name')),
                DropdownButtonFormField<String>(
                  initialValue: role,
                  decoration: const InputDecoration(labelText: 'Role'),
                  items: const [
                    DropdownMenuItem(
                        value: 'neurologist', child: Text('Neurologist')),
                    DropdownMenuItem(value: 'ms_nurse', child: Text('MS Nurse')),
                    DropdownMenuItem(value: 'gp', child: Text('GP / Primary')),
                    DropdownMenuItem(value: 'pharmacy', child: Text('Pharmacy')),
                    DropdownMenuItem(value: 'other', child: Text('Other')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => role = v);
                  },
                ),
                TextField(
                    controller: clinicCtrl,
                    decoration: const InputDecoration(labelText: 'Clinic')),
                TextField(
                    controller: phoneCtrl,
                    decoration: const InputDecoration(labelText: 'Phone')),
              ],
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel')),
              FilledButton(
                onPressed: () async {
                  if (nameCtrl.text.trim().isEmpty) return;
                  await ref.read(databaseProvider).addCareTeamMember(
                        CareTeamMembersCompanion.insert(
                          name: nameCtrl.text.trim(),
                          role: role,
                          clinic: Value(clinicCtrl.text.trim()),
                          phone: Value(phoneCtrl.text.trim()),
                        ),
                      );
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
      phoneCtrl.dispose();
      clinicCtrl.dispose();
    }
  }
}

class _DocumentsTab extends ConsumerWidget {
  const _DocumentsTab({required this.docs});

  final List<VaultDocument> docs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _pickAndSaveDocument(context, ref),
        icon: const Icon(Icons.upload_file),
        label: const Text('Add Document'),
      ),
      body: docs.isEmpty
          ? const Center(
              child: Text('Store MRI reports, lab PDFs, and prescriptions locally.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: docs.length,
              itemBuilder: (ctx, i) {
                final d = docs[i];
                final encrypted = d.localPath.endsWith('.msv');
                return Card(
                  child: ListTile(
                    leading: IconBadge(
                      icon: encrypted
                          ? Icons.enhanced_encryption_outlined
                          : Icons.description_outlined,
                    ),
                    title: Text(d.title),
                    subtitle: Text(
                      '${d.category.toUpperCase()} • ${DateFormat.yMMMd().format(d.documentDate)}'
                      '${encrypted ? ' • Encrypted (AES-256-GCM)' : ''}',
                    ),
                    onTap: () => _openDecryptedDocument(context, ref, d),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final file = File(d.localPath);
                        await VaultCryptoService.secureDeleteFile(file);
                        await ref
                            .read(databaseProvider)
                            .deleteVaultDocument(d.id);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _openDecryptedDocument(
    BuildContext context,
    WidgetRef ref,
    VaultDocument doc,
  ) async {
    try {
      final file = File(doc.localPath);
      if (!await file.exists()) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Document file missing on device.')),
          );
        }
        return;
      }
      if (!context.mounted) return;
      final keyBytes =
          await ref.read(securityServiceProvider).getOrCreateVaultKeyBytes();
      final files = await HealthFileStorage.open();
      await files.share(
        filename: doc.title,
        prepare: (destination) => VaultCryptoService.decryptToFile(
          file: file,
          destination: destination,
          masterKeyBytes: keyBytes,
        ),
        deliver: (sharedFile) async {
          if (!context.mounted) {
            return const ShareResult('', ShareResultStatus.dismissed);
          }
          return SharePlus.instance.share(
            ShareParams(files: [XFile(sharedFile.path)]),
          );
        },
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the Vault document.')),
        );
      }
    }
  }

  Future<void> _pickAndSaveDocument(BuildContext context, WidgetRef ref) async {
    final files = await HealthFileStorage.open();
    if (!context.mounted) return;
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
    );
    if (result == null || result.files.single.path == null) return;

    final src = File(result.files.single.path!);
    File? destination;
    try {
      if (!context.mounted) return;
      final database = ref.read(databaseProvider);
      final security = ref.read(securityServiceProvider);
      final appDir = await getApplicationDocumentsDirectory();
      final vaultDir = Directory(p.join(appDir.path, 'vault_docs'));
      final keyBytes = await security.getOrCreateVaultKeyBytes();
      destination = await VaultCryptoService.writeEncryptedFile(
        sourceFile: src,
        vaultDir: vaultDir,
        masterKeyBytes: keyBytes,
      );
      await database.addVaultDocument(
        VaultDocumentsCompanion.insert(
          title: p.basename(src.path),
          category: 'mri',
          localPath: destination.path,
          documentDate: DateTime.now(),
        ),
      );
    } catch (error) {
      if (destination != null) {
        await VaultCryptoService.secureDeleteFile(destination);
      }
      if (context.mounted) {
        final message = error is VaultFileTooLarge
            ? 'Choose a document that is 25 MiB or smaller.'
            : 'Could not add the document to the Vault.';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    } finally {
      await files.removePickerCopy(src);
    }
  }
}

class _AppointmentsTab extends ConsumerWidget {
  const _AppointmentsTab({required this.appointments});

  final List<Appointment> appointments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addAppointment(context, ref),
        icon: const Icon(Icons.event),
        label: const Text('Add Appointment'),
      ),
      body: appointments.isEmpty
          ? const Center(
              child: Text('Track neurologist visits, MRIs, labs, and infusions.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: appointments.length,
              itemBuilder: (ctx, i) {
                final a = appointments[i];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: Text(a.title),
                    subtitle: Text(
                      '${a.type.toUpperCase()} • ${DateFormat.yMMMd().add_jm().format(a.dateTimeAt)}'
                      '${a.location.isNotEmpty ? ' • ${a.location}' : ''}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref
                          .read(databaseProvider)
                          .deleteAppointment(a.id),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _addAppointment(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    String type = 'neuro';
    DateTime pickedDate = DateTime.now().add(const Duration(days: 7));

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Add Appointment'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Title')),
                DropdownButtonFormField<String>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: const [
                    DropdownMenuItem(value: 'neuro', child: Text('Neurologist')),
                    DropdownMenuItem(value: 'mri', child: Text('MRI Scan')),
                    DropdownMenuItem(value: 'lab', child: Text('Bloodwork / Lab')),
                    DropdownMenuItem(value: 'infusion', child: Text('Infusion')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => type = v);
                  },
                ),
                TextField(
                    controller: locCtrl,
                    decoration: const InputDecoration(labelText: 'Location')),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Date: ${DateFormat.yMMMd().format(pickedDate)}'),
                  trailing: const Icon(Icons.date_range),
                  onTap: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: pickedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 730)),
                    );
                    if (d != null) setState(() => pickedDate = d);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel')),
              FilledButton(
                onPressed: () async {
                  if (titleCtrl.text.trim().isEmpty) return;
                  await ref.read(databaseProvider).addAppointment(
                        AppointmentsCompanion.insert(
                          title: titleCtrl.text.trim(),
                          type: type,
                          dateTimeAt: pickedDate,
                          location: Value(locCtrl.text.trim()),
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      );
    } finally {
      titleCtrl.dispose();
      locCtrl.dispose();
    }
  }
}
