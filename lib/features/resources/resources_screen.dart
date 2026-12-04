import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/database/app_database.dart';
import '../../core/layout/foldable_layout.dart';
import '../../core/providers.dart';

class BundledResource {
  const BundledResource({
    required this.id,
    required this.title,
    required this.region,
    required this.category,
    required this.description,
    required this.url,
    required this.phone,
  });

  factory BundledResource.fromJson(Map<String, dynamic> j) => BundledResource(
        id: j['id'] as String,
        title: j['title'] as String,
        region: j['region'] as String,
        category: j['category'] as String,
        description: j['description'] as String,
        url: j['url'] as String? ?? '',
        phone: j['phone'] as String? ?? '',
      );

  final String id;
  final String title;
  final String region;
  final String category;
  final String description;
  final String url;
  final String phone;
}

final bundledResourcesProvider = FutureProvider<List<BundledResource>>((ref) async {
  final raw = await rootBundle.loadString('assets/resources/ms_directory.json');
  final list = jsonDecode(raw) as List<dynamic>;
  return list
      .map((e) => BundledResource.fromJson(e as Map<String, dynamic>))
      .toList();
});

final personalResourcesProvider = StreamProvider<List<PersonalResource>>((ref) {
  return ref.watch(databaseProvider).watchPersonalResources();
});

class ResourcesScreen extends ConsumerStatefulWidget {
  const ResourcesScreen({super.key});

  @override
  ConsumerState<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends ConsumerState<ResourcesScreen> {
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileStreamProvider).value;
    final region = profile?.regionCode ?? 'GLOBAL';
    final bundledAsync = ref.watch(bundledResourcesProvider);
    final personalAsync = ref.watch(personalResourcesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Assistance & Resources')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addPersonalResource(context, ref),
        icon: const Icon(Icons.bookmark_add_outlined),
        label: const Text('Save Resource'),
      ),
      body: AdaptiveContentContainer(
        child: ListView(
          padding: const EdgeInsets.all(16),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['all', 'society', 'financial', 'cooling', 'helpline']
                  .map((cat) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(cat.toUpperCase()),
                          selected: _selectedCategory == cat,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Curated MS Directory ($region + Global)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          bundledAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error loading directory: $e'),
            data: (items) {
              final filtered = items.where((r) {
                final regionMatch =
                    region == 'GLOBAL' || r.region == 'GLOBAL' || r.region == region;
                final catMatch =
                    _selectedCategory == 'all' || r.category == _selectedCategory;
                return regionMatch && catMatch;
              }).toList();

              return Column(
                children: filtered
                    .map((r) => Card(
                          child: ListTile(
                            title: Text(r.title),
                            subtitle: Text('${r.region} • ${r.description}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (r.phone.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.call),
                                    onPressed: () => launchUrl(
                                        Uri(scheme: 'tel', path: r.phone)),
                                  ),
                                if (r.url.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.open_in_new),
                                    onPressed: () => _launchSafeUrl(r.url),
                                  ),
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 20),
          Text(
            'My Saved Resources',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          personalAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (e, _) => Text('Error: $e'),
            data: (saved) {
              if (saved.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Save your local clinics, physio, or support links here.'),
                  ),
                );
              }
              return Column(
                children: saved
                    .map((s) => Card(
                          child: ListTile(
                            title: Text(s.title),
                            subtitle: Text(
                                '${s.phone} ${s.url} ${s.notes}'.trim()),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (s.phone.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.call),
                                    onPressed: () => launchUrl(
                                        Uri(scheme: 'tel', path: s.phone)),
                                  ),
                                if (s.url.isNotEmpty)
                                  IconButton(
                                    icon: const Icon(Icons.open_in_new),
                                    onPressed: () => _launchSafeUrl(s.url),
                                  ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => ref
                                      .read(databaseProvider)
                                      .deletePersonalResource(s.id),
                                ),
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    ),
    );
  }

  Future<void> _launchSafeUrl(String raw) async {
    final uri = Uri.tryParse(raw.trim());
    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      return;
    }
    await launchUrl(uri);
  }

  Future<void> _addPersonalResource(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final urlCtrl = TextEditingController();

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Save Personal Resource'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title')),
              TextField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(labelText: 'Phone')),
              TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(labelText: 'Website URL')),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                await ref.read(databaseProvider).addPersonalResource(
                      PersonalResourcesCompanion.insert(
                        title: titleCtrl.text.trim(),
                        phone: Value(phoneCtrl.text.trim()),
                        url: Value(urlCtrl.text.trim()),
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
      titleCtrl.dispose();
      phoneCtrl.dispose();
      urlCtrl.dispose();
    }
  }
}
