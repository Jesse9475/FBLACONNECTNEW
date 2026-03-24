import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/thread.dart';
import '../../providers/messages_provider.dart';
import '../../theme/colors.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatScreen extends StatefulWidget {
  final String threadId;

  const ChatScreen({super.key, required this.threadId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  Thread? _thread;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final msgs = context.read<MessagesProvider>();
    await msgs.loadMessages(widget.threadId);
    _thread = msgs.threads.firstWhere(
      (t) => t.id == widget.threadId,
      orElse: () => Thread(id: widget.threadId, name: 'Chat'),
    );
    setState(() {});
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    await context.read<MessagesProvider>().sendMessage(widget.threadId, text);
    _scrollToBottom();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final msgs = context.watch<MessagesProvider>();
    final messages = msgs.messagesFor(widget.threadId);
    final thread = _thread;
    final isGroup = thread?.isGroupChat ?? false;

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: thread != null
            ? Row(
                children: [
                  Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: thread.isPinned ? FBLAColors.primary : FBLAColors.bgSecondary,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: thread.isGroupChat
                        ? const Icon(Icons.people, size: 16, color: Colors.white)
                        : Text(_initials(thread.name), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: thread.isPinned ? Colors.white : FBLAColors.primary)),
                  ),
                  const SizedBox(width: 8),
                  Text(thread.name, style: const TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 15)),
                ],
              )
            : const Text('Chat', style: TextStyle(color: FBLAColors.textPrimary)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final showName = isGroup && !msg.isMine &&
                    (i == 0 || messages[i - 1].senderId != msg.senderId);
                return _MessageBubble(message: msg, showName: showName, isGroup: isGroup);
              },
            ),
          ),
          Container(
            padding: EdgeInsets.only(
              left: 12, right: 12, top: 8,
              bottom: MediaQuery.of(context).viewInsets.bottom + MediaQuery.of(context).padding.bottom + 8,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: FBLAColors.border, width: 0.5)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Message...',
                      hintStyle: const TextStyle(color: FBLAColors.textTertiary, fontSize: 14),
                      filled: true,
                      fillColor: FBLAColors.bgSecondary,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    maxLines: null,
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _send,
                  child: Container(
                    width: 36, height: 36,
                    decoration: const BoxDecoration(color: FBLAColors.primary, shape: BoxShape.circle),
                    child: const Icon(Icons.send, color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final message;
  final bool showName;
  final bool isGroup;

  const _MessageBubble({required this.message, this.showName = false, this.isGroup = false});

  @override
  Widget build(BuildContext context) {
    final isMine = message.isMine as bool;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        crossAxisAlignment: isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (showName)
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 2),
              child: Text(message.senderName, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            ),
          Row(
            mainAxisAlignment: isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isMine && isGroup) ...[
                Container(
                  width: 22, height: 22,
                  decoration: const BoxDecoration(color: FBLAColors.bgSecondary, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(
                    message.senderName.isNotEmpty ? message.senderName[0].toUpperCase() : '?',
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: FBLAColors.primary),
                  ),
                ),
                const SizedBox(width: 6),
              ],
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isMine ? FBLAColors.primary : FBLAColors.bgSecondary,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(14),
                      topRight: const Radius.circular(14),
                      bottomLeft: Radius.circular(isMine ? 14 : 4),
                      bottomRight: Radius.circular(isMine ? 4 : 14),
                    ),
                  ),
                  child: Text(
                    message.body,
                    style: TextStyle(fontSize: 14, color: isMine ? Colors.white : FBLAColors.textPrimary),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 8, right: 8),
            child: Text(
              timeago.format(message.createdAt),
              style: const TextStyle(fontSize: 9, color: FBLAColors.textTertiary),
            ),
          ),
        ],
      ),
    );
  }
}

String _initials(String name) {
  final parts = name.trim().split(' ');
  if (parts.length >= 2) return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  return name.isNotEmpty ? name[0].toUpperCase() : '?';
}
