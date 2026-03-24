abstract class Routes {
  // Auth
  static const welcome = '/welcome';
  static const phoneEntry = '/phone';
  static const smsVerify = '/verify';
  static const roleSelect = '/role-select';

  // Member onboarding
  static const memberName = '/onboarding/member/name';
  static const memberSchool = '/onboarding/member/school';
  static const memberChapter = '/onboarding/member/chapter';
  static const memberInterests = '/onboarding/member/interests';
  static const memberTour = '/onboarding/member/tour';

  // Advisor onboarding
  static const advisorCode = '/onboarding/advisor/code';
  static const advisorVerify = '/onboarding/advisor/verify';
  static const advisorTour = '/onboarding/advisor/tour';

  // Main shell
  static const feed = '/feed';
  static const postDetail = '/feed/post/:postId';
  static const newPost = '/feed/new';

  static const messages = '/messages';
  static const chat = '/messages/:threadId';

  static const events = '/events';
  static const eventDetail = '/events/:eventId';
  static const newEvent = '/events/new';

  static const hub = '/hub';
  static const resourceDetail = '/hub/:itemId';
  static const newResource = '/hub/new';

  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const settings = '/profile/settings';
  static const adminPanel = '/profile/admin';
  static const badgeDetail = '/profile/badges';

  // Helpers
  static String postDetailPath(String postId) => '/feed/post/$postId';
  static String chatPath(String threadId) => '/messages/$threadId';
  static String eventDetailPath(String eventId) => '/events/$eventId';
  static String resourceDetailPath(String itemId) => '/hub/$itemId';
}
