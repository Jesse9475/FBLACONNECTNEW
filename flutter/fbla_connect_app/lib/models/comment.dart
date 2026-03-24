import 'user.dart';

class Comment {
  final String id;
  final String postId;
  final String userId;
  final String userName;
  final UserRole userRole;
  final String? userAvatarUrl;
  final String body;
  final DateTime createdAt;

  const Comment({
    required this.id,
    required this.postId,
    required this.userId,
    required this.userName,
    required this.userRole,
    this.userAvatarUrl,
    required this.body,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'] as String,
      postId: json['post_id'] as String,
      userId: json['user_id'] as String,
      userName: json['user_name'] as String? ?? '',
      userRole: UserRoleExt.fromString(json['user_role'] as String? ?? 'member'),
      userAvatarUrl: json['user_avatar_url'] as String?,
      body: json['body'] as String? ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
