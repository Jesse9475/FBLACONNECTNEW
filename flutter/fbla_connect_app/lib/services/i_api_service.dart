import '../models/user.dart';
import '../models/post.dart';
import '../models/comment.dart';
import '../models/announcement.dart';
import '../models/event.dart';
import '../models/hub_item.dart';
import '../models/thread.dart';
import '../models/message.dart';
import '../models/badge.dart';
import '../models/chapter.dart';

abstract class IApiService {
  // Auth
  Future<String> signInWithPhone(String phone);
  Future<AppUser> verifyCode(String phone, String code);
  Future<AppUser> googleSignIn();
  Future<AppUser> completeOnboarding(Map<String, dynamic> data);
  Future<AppUser> getCurrentUser();
  Future<void> signOut();

  // Invite codes
  Future<Chapter?> verifyMemberCode(String chapterId, String code);
  Future<Map<String, dynamic>> verifyAdvisorCode(String code);

  // Feed
  Future<List<Post>> getPosts();
  Future<Post> getPost(String postId);
  Future<void> likePost(String postId);
  Future<Post> createPost(Map<String, dynamic> data);
  Future<void> deletePost(String postId);

  // Comments
  Future<List<Comment>> getComments(String postId);
  Future<Comment> addComment(String postId, String body);

  // Announcements
  Future<List<Announcement>> getAnnouncements();
  Future<Announcement> createAnnouncement(Map<String, dynamic> data);

  // Events
  Future<List<FBLAEvent>> getEvents();
  Future<FBLAEvent> getEvent(String eventId);
  Future<void> rsvpEvent(String eventId);
  Future<FBLAEvent> createEvent(Map<String, dynamic> data);

  // Hub
  Future<List<HubItem>> getHubItems({String? query, String? category});
  Future<HubItem> getHubItem(String id);
  Future<HubItem> createHubItem(Map<String, dynamic> data);
  Future<void> deleteHubItem(String id);

  // Messages
  Future<List<Thread>> getThreads();
  Future<List<Message>> getMessages(String threadId);
  Future<Message> sendMessage(String threadId, String body);

  // Profile
  Future<AppUser> updateProfile(Map<String, dynamic> data);
  Future<List<FBLABadge>> getBadges(String userId);

  // Org
  Future<List<Chapter>> getChapters({String? query});
  Future<List<District>> getDistricts();

  // Admin
  Future<List<AppUser>> getChapterMembers(String chapterId);
  Future<String> generateMemberCode(String chapterId);
  Future<String> generateAdvisorCode(Map<String, dynamic> data);

  // Debug (mock only)
  Future<void> switchUser(String userId);
  List<AppUser> get debugUsers;
}
