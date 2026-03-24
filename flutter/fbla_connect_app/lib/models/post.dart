import 'user.dart';

class Post {
  final String id;
  final String userId;
  final String userName;
  final UserRole userRole;
  final String? userAvatarUrl;
  final String caption;
  final String? mediaUrl;
  final int likeCount;
  final int commentCount;
  final bool isLikedByMe;
  final String scope; // 'chapter', 'district', 'national'
  final String? chapterId;
  final String? districtId;
  final bool isPublic;
  final DateTime createdAt;

  const Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userRole,
    this.userAvatarUrl,
    required this.caption,
    this.mediaUrl,
    this.likeCount = 0,
    this.commentCount = 0,
    this.isLikedByMe = false,
    this.scope = 'chapter',
    this.chapterId,
    this.districtId,
    this.isPublic = true,
    required this.createdAt,
  });

  Post copyWith({bool? isLikedByMe, int? likeCount}) {
    return Post(
      id: id,
      userId: userId,
      userName: userName,
      userRole: userRole,
      userAvatarUrl: userAvatarUrl,
      caption: caption,
      mediaUrl: mediaUrl,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount,
      isLikedByMe: isLikedByMe ?? this.isLikedByMe,
      scope: scope,
      chapterId: chapterId,
      districtId: districtId,
      isPublic: isPublic,
      createdAt: createdAt,
    );
  }

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      userName: json['user_name'] as String? ?? '',
      userRole: UserRoleExt.fromString(json['user_role'] as String? ?? 'member'),
      userAvatarUrl: json['user_avatar_url'] as String?,
      caption: json['caption'] as String? ?? '',
      mediaUrl: json['media_url'] as String?,
      likeCount: json['like_count'] as int? ?? 0,
      commentCount: json['comment_count'] as int? ?? 0,
      isLikedByMe: json['is_liked_by_me'] as bool? ?? false,
      scope: json['scope'] as String? ?? 'chapter',
      chapterId: json['chapter_id'] as String?,
      districtId: json['district_id'] as String?,
      isPublic: json['is_public'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
