import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/comment.dart';
import '../../models/post.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/feed_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/avatar_circle.dart';
import '../../widgets/post_card.dart';
import '../../widgets/role_badge.dart';
import 'package:timeago/timeago.dart' as timeago;

class PostDetailScreen extends StatefulWidget {
  final String postId;

  const PostDetailScreen({super.key, required this.postId});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  List<Comment> _comments = [];
  bool _loadingComments = true;
  final _commentController = TextEditingController();
  bool _submitting = false;
  Post? _post;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final feed = context.read<FeedProvider>();
    try {
      _post = await feed.getComments(widget.postId).then((_) async {
        final posts = feed.posts;
        return posts.firstWhere((p) => p.id == widget.postId,
            orElse: () => posts.first);
      });
    } catch (_) {}

    final comments = await context.read<FeedProvider>().getComments(widget.postId);
    if (mounted) {
      setState(() {
        _comments = comments;
        _loadingComments = false;
        _post = context.read<FeedProvider>().posts.firstWhere(
              (p) => p.id == widget.postId,
              orElse: () => Post(
                id: widget.postId,
                userId: '',
                userName: '',
                userRole: UserRole.member,
                caption: '',
                createdAt: DateTime.now(),
              ),
            );
      });
    }
  }

  Future<void> _submit() async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    setState(() => _submitting = true);
    final comment = await context.read<FeedProvider>().addComment(widget.postId, text);
    if (comment != null && mounted) {
      setState(() {
        _comments.add(comment);
        _commentController.clear();
        _submitting = false;
      });
    } else {
      setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthProvider>().currentUser;
    final canComment = currentUser?.canComment ?? false;
    final feed = context.watch<FeedProvider>();
    final post = feed.posts.firstWhere(
      (p) => p.id == widget.postId,
      orElse: () => Post(
        id: widget.postId,
        userId: '',
        userName: 'Loading...',
        userRole: UserRole.member,
        caption: '',
        createdAt: DateTime.now(),
      ),
    );

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Post', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                PostCard(
                  post: post,
                  onTap: () {},
                  onLike: () => context.read<FeedProvider>().toggleLike(post.id),
                  showFullCaption: true,
                ),
                const SizedBox(height: 8),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      const Icon(Icons.chat_bubble_outline, size: 16, color: FBLAColors.textSecondary),
                      const SizedBox(width: 6),
                      Text(
                        'Comments (${_comments.length})',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: FBLAColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                if (_loadingComments)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator(color: FBLAColors.primary, strokeWidth: 2)),
                  )
                else if (_comments.isEmpty && !canComment)
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(20),
                    child: const Center(
                      child: Text(
                        'Comments are visible to advisors.',
                        style: TextStyle(color: FBLAColors.textTertiary, fontSize: 13),
                      ),
                    ),
                  )
                else
                  ...(_comments.map((c) => _CommentTile(comment: c))),
                const SizedBox(height: 80),
              ],
            ),
          ),
          if (canComment)
            Container(
              padding: EdgeInsets.only(
                left: 16, right: 16, top: 10,
                bottom: MediaQuery.of(context).viewInsets.bottom + 12,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: FBLAColors.border, width: 0.5)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Add a comment...',
                        hintStyle: const TextStyle(color: FBLAColors.textTertiary, fontSize: 14),
                        filled: true,
                        fillColor: FBLAColors.bgSecondary,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      ),
                      maxLines: null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _submitting
                      ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(strokeWidth: 2, color: FBLAColors.primary))
                      : IconButton(
                          icon: const Icon(Icons.send, color: FBLAColors.primary),
                          onPressed: _submit,
                        ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  final Comment comment;

  const _CommentTile({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AvatarCircle(
            initials: _initials(comment.userName),
            size: 28,
            role: comment.userRole,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(comment.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 4),
                    RoleBadge(role: comment.userRole),
                    const Spacer(),
                    Text(timeago.format(comment.createdAt), style: const TextStyle(fontSize: 10, color: FBLAColors.textTertiary)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(comment.body, style: const TextStyle(fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
