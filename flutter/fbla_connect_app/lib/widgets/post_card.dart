import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/post.dart';
import '../models/user.dart';
import '../theme/colors.dart';
import 'avatar_circle.dart';
import 'role_badge.dart';

class PostCard extends StatefulWidget {
  final Post post;
  final VoidCallback onTap;
  final VoidCallback onLike;
  final bool showFullCaption;

  const PostCard({
    super.key,
    required this.post,
    required this.onTap,
    required this.onLike,
    this.showFullCaption = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> with SingleTickerProviderStateMixin {
  late AnimationController _likeAnim;

  @override
  void initState() {
    super.initState();
    _likeAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 1.0,
      upperBound: 1.3,
    );
  }

  @override
  void dispose() {
    _likeAnim.dispose();
    super.dispose();
  }

  void _handleLike() async {
    await _likeAnim.forward();
    await _likeAnim.reverse();
    widget.onLike();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final timeStr = timeago.format(post.createdAt);

    String scopeLabel;
    switch (post.scope) {
      case 'national':
        scopeLabel = 'National';
        break;
      case 'district':
        scopeLabel = 'District';
        break;
      default:
        scopeLabel = 'Chapter';
    }

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.border, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                AvatarCircle(
                  initials: _initials(post.userName),
                  size: 28,
                  role: post.userRole,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(post.userName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 4),
                          RoleBadge(role: post.userRole),
                        ],
                      ),
                      Text(
                        '$timeStr · $scopeLabel',
                        style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz, size: 18, color: FBLAColors.textTertiary),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            // Caption
            const SizedBox(height: 8),
            Text(
              post.caption,
              style: const TextStyle(fontSize: 14, color: FBLAColors.textPrimary, height: 1.5),
              maxLines: widget.showFullCaption ? null : 4,
              overflow: widget.showFullCaption ? null : TextOverflow.ellipsis,
            ),
            // Media placeholder
            if (post.mediaUrl != null) ...[
              const SizedBox(height: 8),
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FBLAColors.bgTertiary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.image, size: 40, color: FBLAColors.textTertiary),
              ),
            ],
            // Actions
            const SizedBox(height: 8),
            Row(
              children: [
                ScaleTransition(
                  scale: _likeAnim,
                  child: GestureDetector(
                    onTap: _handleLike,
                    child: Icon(
                      post.isLikedByMe ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: post.isLikedByMe ? Colors.red : FBLAColors.textTertiary,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '${post.likeCount}',
                  style: TextStyle(
                    fontSize: 12,
                    color: post.isLikedByMe ? Colors.red : FBLAColors.textTertiary,
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: widget.onTap,
                  child: const Icon(Icons.chat_bubble_outline, size: 18, color: FBLAColors.textTertiary),
                ),
                const SizedBox(width: 4),
                Text(
                  '${post.commentCount}',
                  style: const TextStyle(fontSize: 12, color: FBLAColors.textTertiary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
