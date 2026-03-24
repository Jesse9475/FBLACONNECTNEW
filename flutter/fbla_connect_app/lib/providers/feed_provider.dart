import 'package:flutter/foundation.dart';
import '../models/post.dart';
import '../models/comment.dart';
import '../models/announcement.dart';
import '../services/i_api_service.dart';

class FeedProvider extends ChangeNotifier {
  final IApiService api;

  FeedProvider({required this.api});

  List<Post> _posts = [];
  List<Announcement> _announcements = [];
  bool _isLoading = false;
  String? _error;

  List<Post> get posts => _posts;
  List<Announcement> get announcements => _announcements;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadFeed() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        api.getPosts(),
        api.getAnnouncements(),
      ]);
      _posts = results[0] as List<Post>;
      _announcements = results[1] as List<Announcement>;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleLike(String postId) async {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;

    final post = _posts[idx];
    final wasLiked = post.isLikedByMe;
    // Optimistic update
    _posts[idx] = post.copyWith(
      isLikedByMe: !wasLiked,
      likeCount: wasLiked ? post.likeCount - 1 : post.likeCount + 1,
    );
    notifyListeners();

    try {
      await api.likePost(postId);
    } catch (_) {
      // Revert on error
      _posts[idx] = post;
      notifyListeners();
    }
  }

  Future<Post?> createPost(Map<String, dynamic> data) async {
    try {
      final post = await api.createPost(data);
      _posts.insert(0, post);
      notifyListeners();
      return post;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return null;
    }
  }

  Future<List<Comment>> getComments(String postId) async {
    try {
      return await api.getComments(postId);
    } catch (_) {
      return [];
    }
  }

  Future<Comment?> addComment(String postId, String body) async {
    try {
      final comment = await api.addComment(postId, body);
      // Update comment count
      final idx = _posts.indexWhere((p) => p.id == postId);
      if (idx != -1) {
        final post = _posts[idx];
        _posts[idx] = Post(
          id: post.id,
          userId: post.userId,
          userName: post.userName,
          userRole: post.userRole,
          userAvatarUrl: post.userAvatarUrl,
          caption: post.caption,
          mediaUrl: post.mediaUrl,
          likeCount: post.likeCount,
          commentCount: post.commentCount + 1,
          isLikedByMe: post.isLikedByMe,
          scope: post.scope,
          chapterId: post.chapterId,
          districtId: post.districtId,
          isPublic: post.isPublic,
          createdAt: post.createdAt,
        );
        notifyListeners();
      }
      return comment;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return null;
    }
  }
}
