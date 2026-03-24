class Message {
  final String id;
  final String threadId;
  final String senderId;
  final String senderName;
  final String? senderAvatarUrl;
  final String body;
  final String? mediaUrl;
  final DateTime createdAt;
  final bool isMine;

  const Message({
    required this.id,
    required this.threadId,
    required this.senderId,
    required this.senderName,
    this.senderAvatarUrl,
    required this.body,
    this.mediaUrl,
    required this.createdAt,
    required this.isMine,
  });

  factory Message.fromJson(Map<String, dynamic> json, String currentUserId) {
    return Message(
      id: json['id'] as String,
      threadId: json['thread_id'] as String,
      senderId: json['sender_id'] as String,
      senderName: json['sender_name'] as String? ?? '',
      senderAvatarUrl: json['sender_avatar_url'] as String?,
      body: json['body'] as String? ?? '',
      mediaUrl: json['media_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      isMine: json['sender_id'] == currentUserId,
    );
  }
}
