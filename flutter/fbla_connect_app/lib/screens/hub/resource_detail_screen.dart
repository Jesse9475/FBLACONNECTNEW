import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/hub_item.dart';
import '../../providers/hub_provider.dart';
import '../../theme/colors.dart';
import 'package:timeago/timeago.dart' as timeago;

class ResourceDetailScreen extends StatefulWidget {
  final String itemId;

  const ResourceDetailScreen({super.key, required this.itemId});

  @override
  State<ResourceDetailScreen> createState() => _ResourceDetailScreenState();
}

class _ResourceDetailScreenState extends State<ResourceDetailScreen> {
  HubItem? _item;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final item = await context.read<HubProvider>().getHubItem(widget.itemId).catchError((_) async {
        // fallback from list
        return context.read<HubProvider>().items.firstWhere((i) => i.id == widget.itemId);
      });
      if (mounted) setState(() { _item = item; _loading = false; });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: FBLAColors.primary)));
    }
    if (_item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Resource')),
        body: const Center(child: Text('Resource not found.')),
      );
    }

    final item = _item!;
    final catColor = FBLAColors.categoryColor(item.category);

    IconData icon;
    switch (item.category.toLowerCase()) {
      case 'study guides': icon = Icons.menu_book; break;
      case 'templates': icon = Icons.assignment; break;
      case 'events': icon = Icons.event; break;
      case 'practice': icon = Icons.edit_note; break;
      default: icon = Icons.insert_drive_file;
    }

    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Resource', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'report') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Report submitted. Thank you.')),
                );
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'report', child: Text('Report')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(color: catColor, borderRadius: BorderRadius.circular(14)),
                      child: Icon(icon, size: 26, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(item.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      'By ${item.authorName} · ${item.category} · ${timeago.format(item.createdAt)}',
                      style: const TextStyle(fontSize: 11, color: FBLAColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    children: [
                      _MetaBadge(label: item.visibility == 'public' ? 'Public' : 'Members only', bg: FBLAColors.paleBlue, textColor: FBLAColors.primary),
                      if (item.filePath != null)
                        _MetaBadge(label: item.filePath!.split('.').last.toUpperCase(), bg: FBLAColors.bgSecondary, textColor: FBLAColors.textSecondary),
                      _MetaBadge(label: item.scope == 'district' ? 'District' : 'Chapter', bg: FBLAColors.bgSecondary, textColor: FBLAColors.textSecondary),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  Text(item.body, style: const TextStyle(fontSize: 14, height: 1.6, color: FBLAColors.textPrimary)),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
          if (item.filePath != null)
            Container(
              padding: EdgeInsets.only(
                left: 16, right: 16, top: 12,
                bottom: MediaQuery.of(context).padding.bottom + 12,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: FBLAColors.border, width: 0.5)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Download started!')),
                  ),
                  icon: const Icon(Icons.download, size: 18),
                  label: const Text('Download attachment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: FBLAColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MetaBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color textColor;

  const _MetaBadge({required this.label, required this.bg, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(fontSize: 11, color: textColor, fontWeight: FontWeight.w500)),
    );
  }
}

extension _HubProviderExt on HubProvider {
  Future<HubItem> getHubItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return items.firstWhere((i) => i.id == id);
  }
}
