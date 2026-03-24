import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/hub_item.dart';
import '../../models/user.dart';
import '../../providers/hub_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/fbla_app_bar.dart';
import '../../widgets/role_gate.dart';
import 'package:timeago/timeago.dart' as timeago;

class HubScreen extends StatefulWidget {
  const HubScreen({super.key});

  @override
  State<HubScreen> createState() => _HubScreenState();
}

class _HubScreenState extends State<HubScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HubProvider>().loadItems();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hub = context.watch<HubProvider>();

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: FBLAAppBar(
        title: 'Resource Hub',
        actions: [
          RoleGate(
            minimumRole: UserRole.chapterAdvisor,
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: () => context.push(Routes.newResource),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: _searchController,
              onChanged: (q) => context.read<HubProvider>().search(q),
              decoration: InputDecoration(
                hintText: 'Search resources...',
                hintStyle: const TextStyle(color: FBLAColors.textTertiary, fontSize: 14),
                prefixIcon: const Icon(Icons.search, size: 18, color: FBLAColors.textTertiary),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 16, color: FBLAColors.textTertiary),
                        onPressed: () {
                          _searchController.clear();
                          context.read<HubProvider>().search('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: FBLAColors.bgSecondary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: FBLAColors.border, width: 0.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: FBLAColors.border, width: 0.5),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
          // Category chips
          if (hub.categories.length > 1)
            Container(
              color: Colors.white,
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: hub.categories.length,
                itemBuilder: (_, i) {
                  final cat = hub.categories[i];
                  final isSelected = hub.selectedCategory == cat;
                  return GestureDetector(
                    onTap: () => context.read<HubProvider>().filterByCategory(cat),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected ? FBLAColors.primary : FBLAColors.bgSecondary,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? FBLAColors.primary : FBLAColors.border,
                          width: isSelected ? 1.5 : 0.5,
                        ),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.white : FBLAColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          const Divider(height: 1),
          // Resource list
          Expanded(
            child: hub.isLoading
                ? const Center(child: CircularProgressIndicator(color: FBLAColors.primary))
                : hub.items.isEmpty
                    ? EmptyState(
                        icon: Icons.folder_open,
                        title: 'No resources found',
                        subtitle: 'Try a different search or category.',
                      )
                    : RefreshIndicator(
                        onRefresh: () => context.read<HubProvider>().loadItems(),
                        color: FBLAColors.primary,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: hub.items.length,
                          itemBuilder: (_, i) => _ResourceCard(
                            item: hub.items[i],
                            onTap: () => context.push(Routes.resourceDetailPath(hub.items[i].id)),
                          ),
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  final HubItem item;
  final VoidCallback onTap;

  const _ResourceCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final catColor = FBLAColors.categoryColor(item.category);

    IconData icon;
    switch (item.category.toLowerCase()) {
      case 'study guides':
        icon = Icons.menu_book;
        break;
      case 'templates':
        icon = Icons.assignment;
        break;
      case 'events':
        icon = Icons.event;
        break;
      case 'practice':
        icon = Icons.edit_note;
        break;
      default:
        icon = Icons.insert_drive_file;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.border, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: catColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${item.category} · ${item.authorName} · ${timeago.format(item.createdAt)}',
                    style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: FBLAColors.textTertiary, size: 18),
          ],
        ),
      ),
    );
  }
}
