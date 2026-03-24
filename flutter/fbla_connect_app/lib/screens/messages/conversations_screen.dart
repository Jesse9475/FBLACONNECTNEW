import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/thread.dart';
import '../../providers/messages_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/fbla_app_bar.dart';
import 'package:timeago/timeago.dart' as timeago;

class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({super.key});

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MessagesProvider>().loadThreads();
    });
  }

  @override
  Widget build(BuildContext context) {
    final msgs = context.watch<MessagesProvider>();

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: const FBLAAppBar(title: 'Messages'),
      body: msgs.isLoading
          ? const Center(child: CircularProgressIndicator(color: FBLAColors.primary))
          : msgs.threads.isEmpty
              ? EmptyState(icon: Icons.chat_bubble_outline, title: 'No messages yet', subtitle: 'Your conversations will appear here.')
              : RefreshIndicator(
                  onRefresh: () => context.read<MessagesProvider>().loadThreads(),
                  color: FBLAColors.primary,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: msgs.threads.length,
                    itemBuilder: (_, i) {
                      final thread = msgs.threads[i];
                      return _ThreadTile(
                        thread: thread,
                        onTap: () => context.push(Routes.chatPath(thread.id), extra: thread),
                      );
                    },
                  ),
                ),
    );
  }
}

class _ThreadTile extends StatelessWidget {
  final Thread thread;
  final VoidCallback onTap;

  const _ThreadTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (thread.isPinned) return _AdvisorTile(thread: thread, onTap: onTap);
    if (thread.isGroupChat) return _GroupTile(thread: thread, onTap: onTap);
    return _DmTile(thread: thread, onTap: onTap);
  }
}

class _AdvisorTile extends StatelessWidget {
  final Thread thread;
  final VoidCallback onTap;

  const _AdvisorTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FBLAColors.paleBlue,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.secondaryBlue, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: FBLAColors.primary,
                border: Border.all(color: FBLAColors.accent, width: 2),
              ),
              alignment: Alignment.center,
              child: Text(_initials(thread.name), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(thread.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 4),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: FBLAColors.secondaryBlue, borderRadius: BorderRadius.circular(4)), child: const Text('ADVISOR', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))),
                  ]),
                  Text(thread.lastMessage ?? '', style: const TextStyle(fontSize: 11, color: FBLAColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (thread.lastMessageAt != null) Text(timeago.format(thread.lastMessageAt!), style: const TextStyle(fontSize: 9, color: FBLAColors.textTertiary)),
                if (thread.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    width: 18, height: 18,
                    decoration: const BoxDecoration(color: FBLAColors.primary, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Text('${thread.unreadCount}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupTile extends StatelessWidget {
  final Thread thread;
  final VoidCallback onTap;

  const _GroupTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FBLAColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
              child: const Icon(Icons.people, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(thread.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                    const SizedBox(width: 4),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: FBLAColors.accent, borderRadius: BorderRadius.circular(4)), child: const Text('GROUP', style: TextStyle(color: FBLAColors.primary, fontSize: 8, fontWeight: FontWeight.bold))),
                  ]),
                  Text(
                    '${thread.lastSenderName ?? ''}: ${thread.lastMessage ?? ''}',
                    style: const TextStyle(fontSize: 11, color: FBLAColors.lightBlue),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (thread.unreadCount > 0)
              Container(
                width: 18, height: 18,
                decoration: const BoxDecoration(color: FBLAColors.accent, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: Text('${thread.unreadCount}', style: const TextStyle(color: FBLAColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }
}

class _DmTile extends StatelessWidget {
  final Thread thread;
  final VoidCallback onTap;

  const _DmTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.border, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: const BoxDecoration(color: FBLAColors.bgSecondary, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Text(_initials(thread.name), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: FBLAColors.primary)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(thread.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text(thread.lastMessage ?? '', style: const TextStyle(fontSize: 11, color: FBLAColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            if (thread.lastMessageAt != null)
              Text(timeago.format(thread.lastMessageAt!), style: const TextStyle(fontSize: 9, color: FBLAColors.textTertiary)),
          ],
        ),
      ),
    );
  }
}

String _initials(String name) {
  final parts = name.trim().split(' ');
  if (parts.length >= 2) return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  return name.isNotEmpty ? name[0].toUpperCase() : '?';
}
