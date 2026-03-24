import 'user.dart';

class Thread {
  final String id;
  final bool isGroupChat;
  final bool isPinned;
  final String name;
  final List<AppUser> members;
  final String? lastMessage;
  final String? lastSenderName;
  final DateTime? lastMessageAt;
  final int unreadCount;

  const Thread({
    required this.id,
    this.isGroupChat = false,
    this.isPinned = false,
    required this.name,
    this.members = const [],
    this.lastMessage,
    this.lastSenderName,
    this.lastMessageAt,
    this.unreadCount = 0,
  });

  factory Thread.fromJson(Map<String, dynamic> json) {
    return Thread(
      id: json['id'] as String,
      isGroupChat: json['is_group_chat'] as bool? ?? false,
      isPinned: json['is_pinned'] as bool? ?? false,
      name: json['name'] as String? ?? '',
      lastMessage: json['last_message'] as String?,
      lastSenderName: json['last_sender_name'] as String?,
      lastMessageAt: json['last_message_at'] != null
          ? DateTime.parse(json['last_message_at'] as String)
          : null,
      unreadCount: json['unread_count'] as int? ?? 0,
    );
  }
}
