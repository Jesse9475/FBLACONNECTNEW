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
import 'i_api_service.dart';

class MockApiService implements IApiService {
  // Current authenticated user (starts as null — set after sign-in)
  AppUser? _currentUser;

  // --- Mock Users ---
  static final AppUser _alexStudent = const AppUser(
    id: 'user_alex',
    displayName: 'Alex Student',
    username: 'alexs',
    phone: '+15550100',
    bio: 'Future business leader. Love Business Plan and Public Speaking!',
    school: 'Lincoln High School',
    location: 'Bellevue, WA',
    grade: 11,
    role: UserRole.member,
    chapterId: 'chapter_westside',
    chapterName: 'Westside FBLA',
    districtId: 'district_wa1',
    districtName: 'WA District 1',
    interests: ['Business Plan', 'Public Speaking', 'Digital Marketing'],
    eventsAttended: 8,
    badgesEarned: 4,
    competitionWins: 2,
  );

  static final AppUser _ryanKim = const AppUser(
    id: 'user_ryan',
    displayName: 'Ryan Kim',
    username: 'ryank',
    phone: '+15550101',
    bio: 'Junior at Lincoln HS. Competing in E-Business this year.',
    school: 'Lincoln High School',
    grade: 10,
    role: UserRole.member,
    chapterId: 'chapter_westside',
    chapterName: 'Westside FBLA',
    districtId: 'district_wa1',
    districtName: 'WA District 1',
    interests: ['E-Business', 'Computer Science'],
    eventsAttended: 5,
    badgesEarned: 2,
    competitionWins: 1,
  );

  static final AppUser _sophieLee = const AppUser(
    id: 'user_sophie',
    displayName: 'Sophie Lee',
    username: 'sophiel',
    phone: '+15550102',
    bio: 'Chapter President. Marketing and Management competitions.',
    school: 'Lincoln High School',
    grade: 12,
    role: UserRole.member,
    chapterId: 'chapter_westside',
    chapterName: 'Westside FBLA',
    districtId: 'district_wa1',
    districtName: 'WA District 1',
    interests: ['Marketing', 'Management', 'Leadership'],
    eventsAttended: 15,
    badgesEarned: 7,
    competitionWins: 4,
  );

  static final AppUser _mrDavis = const AppUser(
    id: 'user_davis',
    displayName: 'Mr. Davis',
    username: 'mrdavis',
    phone: '+15550200',
    bio: 'Chapter advisor at Lincoln HS. 10 years guiding FBLA members.',
    school: 'Lincoln High School',
    role: UserRole.chapterAdvisor,
    chapterId: 'chapter_westside',
    chapterName: 'Westside FBLA',
    districtId: 'district_wa1',
    districtName: 'WA District 1',
    membersManaged: 42,
    eventsCreated: 12,
    announcementsPosted: 8,
  );

  static final AppUser _mrsChen = const AppUser(
    id: 'user_chen',
    displayName: 'Mrs. Chen',
    username: 'mrschen',
    phone: '+15550201',
    bio: 'District advisor for WA District 1. Passionate about student leadership.',
    role: UserRole.districtAdvisor,
    districtId: 'district_wa1',
    districtName: 'WA District 1',
    membersManaged: 180,
    eventsCreated: 6,
    announcementsPosted: 15,
  );

  static final AppUser _adminUser = const AppUser(
    id: 'user_admin',
    displayName: 'Platform Admin',
    username: 'admin',
    role: UserRole.admin,
  );

  @override
  List<AppUser> get debugUsers => [
        _alexStudent,
        _ryanKim,
        _sophieLee,
        _mrDavis,
        _mrsChen,
        _adminUser,
      ];

  // --- Mock Chapters ---
  static final List<Chapter> _chapters = [
    const Chapter(
      id: 'chapter_westside',
      name: 'Westside FBLA',
      school: 'Lincoln High School',
      districtId: 'district_wa1',
      districtName: 'WA District 1',
      memberCount: 42,
    ),
    const Chapter(
      id: 'chapter_eastside',
      name: 'Eastside FBLA',
      school: 'Eastside High School',
      districtId: 'district_wa1',
      districtName: 'WA District 1',
      memberCount: 35,
    ),
    const Chapter(
      id: 'chapter_northgate',
      name: 'Northgate FBLA',
      school: 'Northgate High School',
      districtId: 'district_wa1',
      districtName: 'WA District 1',
      memberCount: 28,
    ),
  ];

  // --- Mock Announcements ---
  List<Announcement> get _announcements => [
        Announcement(
          id: 'ann_1',
          title: 'National Leadership Conference Registration Open',
          body:
              'Registration for the National Leadership Conference is now open. This year\'s NLC will be held in Atlanta, GA. All members are encouraged to attend. Deadline to register is April 30.',
          scope: 'national',
          createdBy: 'user_admin',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Announcement(
          id: 'ann_2',
          title: 'Spring Conference Registration — Deadline This Friday',
          body:
              'Don\'t miss the WA District 1 Spring Conference! Register your chapter members before this Friday. Topics include leadership, entrepreneurship, and competitive events prep.',
          scope: 'district',
          districtId: 'district_wa1',
          districtName: 'WA District 1',
          createdBy: 'user_chen',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Announcement(
          id: 'ann_3',
          title: 'Chapter Meeting This Friday at 3:30 PM',
          body:
              'Reminder: Chapter meeting this Friday in Room 204. We\'ll be discussing the upcoming Business Plan competition and assigning team roles. Please bring your study materials.',
          scope: 'chapter',
          chapterId: 'chapter_westside',
          chapterName: 'Westside FBLA',
          createdBy: 'user_davis',
          createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        ),
      ];

  // --- Mock Posts ---
  List<Post> get _posts => [
        Post(
          id: 'post_1',
          userId: 'user_davis',
          userName: 'Mr. Davis',
          userRole: UserRole.chapterAdvisor,
          caption:
              'Huge congratulations to our team who just finished the Business Plan competition prep! 🎉 You all have worked incredibly hard this semester. Remember: confidence, clarity, and conviction. See you at the competition!',
          likeCount: 24,
          commentCount: 6,
          isLikedByMe: false,
          scope: 'chapter',
          chapterId: 'chapter_westside',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        Post(
          id: 'post_2',
          userId: 'user_chen',
          userName: 'Mrs. Chen',
          userRole: UserRole.districtAdvisor,
          caption:
              'Reminder to all chapters in WA District 1: the Spring Conference is just 2 weeks away! Make sure your members are registered and have their competitive event materials ready. This is your time to shine.',
          likeCount: 45,
          commentCount: 12,
          isLikedByMe: true,
          scope: 'district',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        ),
        Post(
          id: 'post_3',
          userId: 'user_davis',
          userName: 'Mr. Davis',
          userRole: UserRole.chapterAdvisor,
          caption:
              'Study guide for the State Leadership Conference is now available in the Hub! Check it out under "Study Guides" — it covers all the competitive events and includes practice questions.',
          likeCount: 18,
          commentCount: 3,
          isLikedByMe: false,
          scope: 'chapter',
          chapterId: 'chapter_westside',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Post(
          id: 'post_4',
          userId: 'user_chen',
          userName: 'Mrs. Chen',
          userRole: UserRole.districtAdvisor,
          caption:
              'Great turnout at last week\'s district leadership workshop! Thank you to all the chapters who participated. The energy and enthusiasm from our students is what makes WA District 1 one of the strongest in the state.',
          likeCount: 67,
          commentCount: 20,
          isLikedByMe: false,
          scope: 'district',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
      ];

  // --- Mock Comments ---
  final Map<String, List<Comment>> _comments = {
    'post_1': [
      Comment(
        id: 'cmt_1',
        postId: 'post_1',
        userId: 'user_chen',
        userName: 'Mrs. Chen',
        userRole: UserRole.districtAdvisor,
        body:
            'So proud of the Westside team! Best of luck at the competition — you\'ve got this.',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Comment(
        id: 'cmt_2',
        postId: 'post_1',
        userId: 'user_davis',
        userName: 'Mr. Davis',
        userRole: UserRole.chapterAdvisor,
        body: 'Thank you all for your dedication! Can\'t wait to see you compete.',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ],
    'post_2': [
      Comment(
        id: 'cmt_3',
        postId: 'post_2',
        userId: 'user_davis',
        userName: 'Mr. Davis',
        userRole: UserRole.chapterAdvisor,
        body: 'Our chapter is registered! Looking forward to seeing everyone there.',
        createdAt: DateTime.now().subtract(const Duration(hours: 7)),
      ),
    ],
  };

  // --- Mock Events ---
  List<FBLAEvent> get _events => [
        FBLAEvent(
          id: 'event_1',
          title: 'State Leadership Conference',
          description:
              'The annual State Leadership Conference brings together FBLA members from across Washington state to compete in over 60 competitive events, attend leadership workshops, and network with business professionals.',
          location: 'Seattle Convention Center, Seattle, WA',
          startDate: DateTime.now().add(const Duration(days: 6)),
          endDate: DateTime.now().add(const Duration(days: 8)),
          scope: 'national',
          isRegistered: true,
          isFeatured: true,
          createdBy: 'user_admin',
        ),
        FBLAEvent(
          id: 'event_2',
          title: 'District Spring Conference',
          description:
              'The WA District 1 Spring Conference features competitive events, keynote speakers, and chapter officer elections. All chapters in the district are expected to participate.',
          location: 'Bellevue High School, Bellevue, WA',
          startDate: DateTime.now().add(const Duration(days: 12)),
          endDate: DateTime.now().add(const Duration(days: 12)),
          scope: 'district',
          districtId: 'district_wa1',
          isRegistered: false,
          createdBy: 'user_chen',
        ),
        FBLAEvent(
          id: 'event_3',
          title: 'Chapter Business Plan Competition',
          description:
              'Internal chapter competition to select the team that will represent Westside FBLA at the district level. Teams of 1-3 members will present a 15-minute business plan to a panel of judges.',
          location: 'Lincoln High School, Library',
          startDate: DateTime.now().add(const Duration(days: 19)),
          endDate: DateTime.now().add(const Duration(days: 19)),
          scope: 'chapter',
          chapterId: 'chapter_westside',
          isRegistered: true,
          createdBy: 'user_davis',
        ),
        FBLAEvent(
          id: 'event_4',
          title: 'Leadership Workshop: Public Speaking',
          description:
              'A hands-on workshop covering the fundamentals of effective public speaking, impromptu speaking techniques, and how to excel in FBLA speech competitions.',
          location: 'Lincoln High School, Room 204',
          startDate: DateTime.now().add(const Duration(days: 5)),
          endDate: DateTime.now().add(const Duration(days: 5)),
          scope: 'chapter',
          chapterId: 'chapter_westside',
          isRegistered: false,
          createdBy: 'user_davis',
        ),
      ];

  // --- Mock Hub Items ---
  List<HubItem> get _hubItems => [
        HubItem(
          id: 'hub_1',
          title: 'SLC Preparation Guide — Complete Study Pack',
          body:
              'Everything you need to prepare for the State Leadership Conference. Includes competitive event overviews, sample questions, scoring rubrics, and preparation strategies for over 30 events. Compiled by district leadership.',
          category: 'Study guides',
          authorId: 'user_davis',
          authorName: 'Mr. Davis',
          filePath: 'slc_prep_guide_2026.pdf',
          visibility: 'members',
          scope: 'chapter',
          chapterId: 'chapter_westside',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
        HubItem(
          id: 'hub_2',
          title: 'Business Plan Competition Template',
          body:
              'Official template for the Business Plan competitive event. Includes all required sections: executive summary, company description, market analysis, organization & management, service/product line, marketing & sales, financial projections, and funding request.',
          category: 'Templates',
          authorId: 'user_chen',
          authorName: 'Mrs. Chen',
          filePath: 'business_plan_template_2026.docx',
          visibility: 'members',
          scope: 'district',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        HubItem(
          id: 'hub_3',
          title: 'Public Speaking Evaluation Rubric',
          body:
              'The official scoring rubric used by judges for all FBLA public speaking competitive events. Use this to self-evaluate your performance and identify areas for improvement before the competition.',
          category: 'Practice',
          authorId: 'user_davis',
          authorName: 'Mr. Davis',
          filePath: 'public_speaking_rubric.pdf',
          visibility: 'members',
          scope: 'chapter',
          chapterId: 'chapter_westside',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
        ),
        HubItem(
          id: 'hub_4',
          title: 'Spring Conference Event Schedule',
          body:
              'Complete event schedule for the WA District 1 Spring Conference. Includes competitive event times, room assignments, keynote speaker schedule, and chapter officer election agenda.',
          category: 'Events',
          authorId: 'user_chen',
          authorName: 'Mrs. Chen',
          visibility: 'members',
          scope: 'district',
          districtId: 'district_wa1',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        HubItem(
          id: 'hub_5',
          title: 'Digital Marketing Study Notes',
          body:
              'Comprehensive notes covering digital marketing fundamentals including SEO, social media marketing, email campaigns, Google Analytics, content strategy, and e-commerce basics.',
          category: 'Study guides',
          authorId: 'user_davis',
          authorName: 'Mr. Davis',
          visibility: 'members',
          scope: 'chapter',
          chapterId: 'chapter_westside',
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
        ),
      ];

  // --- Mock Badges ---
  static List<FBLABadge> _badgesForUser(String userId) {
    switch (userId) {
      case 'user_alex':
        return [
          FBLABadge(
            id: 'badge_early',
            name: 'Early Adopter',
            description: 'Joined FBLA Connect in the first wave',
            category: 'special',
            earnedAt: DateTime.now().subtract(const Duration(days: 30)),
          ),
          FBLABadge(
            id: 'badge_event',
            name: 'Event Goer',
            description: 'Attended 5 or more events',
            category: 'engagement',
            earnedAt: DateTime.now().subtract(const Duration(days: 14)),
          ),
          FBLABadge(
            id: 'badge_profile',
            name: 'All Set',
            description: 'Completed your full profile',
            category: 'engagement',
            earnedAt: DateTime.now().subtract(const Duration(days: 29)),
          ),
          FBLABadge(
            id: 'badge_first_like',
            name: 'Community Member',
            description: 'Liked your first post',
            category: 'engagement',
            earnedAt: DateTime.now().subtract(const Duration(days: 28)),
          ),
          // In progress
          FBLABadge(
            id: 'badge_bp',
            name: 'Business Planner',
            description: 'Win a Business Plan competition',
            category: 'competition',
            progress: 1,
            target: 1,
          ),
          FBLABadge(
            id: 'badge_events10',
            name: 'Super Attendee',
            description: 'Attend 10 events',
            category: 'engagement',
            progress: 8,
            target: 10,
          ),
          FBLABadge(
            id: 'badge_leader',
            name: 'Chapter Leader',
            description: 'Hold a chapter officer position',
            category: 'leadership',
            progress: 0,
            target: 1,
          ),
        ];
      case 'user_sophie':
        return [
          FBLABadge(
            id: 'badge_president',
            name: 'Chapter President',
            description: 'Served as chapter president',
            category: 'leadership',
            earnedAt: DateTime.now().subtract(const Duration(days: 90)),
          ),
          FBLABadge(
            id: 'badge_early',
            name: 'Early Adopter',
            description: 'Joined FBLA Connect in the first wave',
            category: 'special',
            earnedAt: DateTime.now().subtract(const Duration(days: 30)),
          ),
          FBLABadge(
            id: 'badge_comp_win',
            name: 'District Champion',
            description: 'Won a district competition',
            category: 'competition',
            earnedAt: DateTime.now().subtract(const Duration(days: 60)),
          ),
        ];
      default:
        return [
          FBLABadge(
            id: 'badge_early',
            name: 'Early Adopter',
            description: 'Joined FBLA Connect in the first wave',
            category: 'special',
            earnedAt: DateTime.now().subtract(const Duration(days: 30)),
          ),
        ];
    }
  }

  // --- Mock Threads ---
  List<Thread> get _threads => [
        Thread(
          id: 'thread_advisor',
          name: 'Mr. Davis',
          isPinned: true,
          members: [_alexStudent, _mrDavis],
          lastMessage: 'Great work on your presentation today!',
          lastSenderName: 'Mr. Davis',
          lastMessageAt: DateTime.now().subtract(const Duration(hours: 2)),
          unreadCount: 1,
        ),
        Thread(
          id: 'thread_westside_group',
          name: 'Westside FBLA',
          isGroupChat: true,
          members: [_alexStudent, _ryanKim, _sophieLee, _mrDavis],
          lastMessage: 'Anyone need a study partner for SLC?',
          lastSenderName: 'Sophie',
          lastMessageAt: DateTime.now().subtract(const Duration(hours: 5)),
          unreadCount: 3,
        ),
        Thread(
          id: 'thread_ryan',
          name: 'Ryan Kim',
          members: [_alexStudent, _ryanKim],
          lastMessage: 'See you at the meeting!',
          lastSenderName: 'Ryan',
          lastMessageAt: DateTime.now().subtract(const Duration(days: 1)),
          unreadCount: 0,
        ),
      ];

  // --- Mock Messages ---
  final Map<String, List<Message>> _messageStore = {
    'thread_advisor': [
      Message(
        id: 'msg_1',
        threadId: 'thread_advisor',
        senderId: 'user_davis',
        senderName: 'Mr. Davis',
        body: 'Hey Alex, how\'s the business plan coming along?',
        createdAt: DateTime.now().subtract(const Duration(hours: 4)),
        isMine: false,
      ),
      Message(
        id: 'msg_2',
        threadId: 'thread_advisor',
        senderId: 'user_alex',
        senderName: 'Alex',
        body: 'It\'s going well! We\'re almost done with the financial section.',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        isMine: true,
      ),
      Message(
        id: 'msg_3',
        threadId: 'thread_advisor',
        senderId: 'user_davis',
        senderName: 'Mr. Davis',
        body: 'Great work on your presentation today!',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        isMine: false,
      ),
    ],
    'thread_westside_group': [
      Message(
        id: 'msg_4',
        threadId: 'thread_westside_group',
        senderId: 'user_ryan',
        senderName: 'Ryan',
        body: 'Is anyone else nervous about SLC next week?',
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        isMine: false,
      ),
      Message(
        id: 'msg_5',
        threadId: 'thread_westside_group',
        senderId: 'user_alex',
        senderName: 'Alex',
        body: 'A little! But we\'ve practiced so much, I think we\'re ready.',
        createdAt: DateTime.now().subtract(const Duration(hours: 5, minutes: 30)),
        isMine: true,
      ),
      Message(
        id: 'msg_6',
        threadId: 'thread_westside_group',
        senderId: 'user_sophie',
        senderName: 'Sophie',
        body: 'Anyone need a study partner for SLC?',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        isMine: false,
      ),
    ],
    'thread_ryan': [
      Message(
        id: 'msg_7',
        threadId: 'thread_ryan',
        senderId: 'user_ryan',
        senderName: 'Ryan',
        body: 'Hey! Are you going to the meeting on Friday?',
        createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
        isMine: false,
      ),
      Message(
        id: 'msg_8',
        threadId: 'thread_ryan',
        senderId: 'user_alex',
        senderName: 'Alex',
        body: 'Yeah for sure! See you at the meeting!',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        isMine: true,
      ),
    ],
  };

  // ------------------------------------------------------------------
  // IApiService implementation
  // ------------------------------------------------------------------

  @override
  Future<String> signInWithPhone(String phone) async {
    await Future.delayed(const Duration(milliseconds: 800));
    // Any phone accepted — mock Supabase sending a code
    return 'SMS_SENT';
  }

  @override
  Future<AppUser> verifyCode(String phone, String code) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    if (code != '123456') {
      throw Exception('Invalid verification code. Use 123456 for demo.');
    }
    // Return user based on phone number
    AppUser user;
    switch (phone.replaceAll(RegExp(r'[^\d]'), '')) {
      case '15550100':
      case '5550100':
        user = _alexStudent;
        break;
      case '15550101':
      case '5550101':
        user = _ryanKim;
        break;
      case '15550200':
      case '5550200':
        user = _mrDavis;
        break;
      case '15550201':
      case '5550201':
        user = _mrsChen;
        break;
      default:
        // New user — return a placeholder that triggers onboarding
        user = AppUser(
          id: 'user_new_${DateTime.now().millisecondsSinceEpoch}',
          displayName: '',
          username: '',
          phone: phone,
          role: UserRole.member,
        );
    }
    _currentUser = user;
    return user;
  }

  @override
  Future<AppUser> googleSignIn() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    _currentUser = _alexStudent;
    return _alexStudent;
  }

  @override
  Future<AppUser> completeOnboarding(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    _currentUser = _currentUser!.copyWith(
      displayName: data['display_name'] as String?,
      username: data['username'] as String?,
      school: data['school'] as String?,
      grade: data['grade'] as int?,
      chapterId: data['chapter_id'] as String?,
      chapterName: data['chapter_name'] as String?,
      districtId: data['district_id'] as String?,
      interests: (data['interests'] as List?)?.cast<String>(),
    );
    return _currentUser!;
  }

  @override
  Future<AppUser> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _currentUser ?? _alexStudent;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }

  @override
  Future<Chapter?> verifyMemberCode(String chapterId, String code) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (code.toUpperCase() == 'WEST24') {
      return _chapters.firstWhere((c) => c.id == 'chapter_westside');
    }
    throw Exception('Invalid invite code. Use WEST24 for demo.');
  }

  @override
  Future<Map<String, dynamic>> verifyAdvisorCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (code.toUpperCase() == 'ADV2024') {
      return {
        'school': 'Lincoln High School',
        'district_id': 'district_wa1',
        'district_name': 'WA District 1',
        'chapter_id': 'chapter_westside',
        'chapter_name': 'Westside FBLA',
        'advisor_level': 'chapter',
      };
    }
    throw Exception('Invalid advisor code. Use ADV2024 for demo.');
  }

  @override
  Future<List<Post>> getPosts() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_posts);
  }

  @override
  Future<Post> getPost(String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _posts.firstWhere((p) => p.id == postId);
  }

  @override
  Future<void> likePost(String postId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // State managed in provider
  }

  @override
  Future<Post> createPost(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = _currentUser ?? _alexStudent;
    return Post(
      id: 'post_new_${DateTime.now().millisecondsSinceEpoch}',
      userId: user.id,
      userName: user.displayName,
      userRole: user.role,
      caption: data['caption'] as String,
      scope: data['scope'] as String? ?? 'chapter',
      chapterId: user.chapterId,
      districtId: user.districtId,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> deletePost(String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<List<Comment>> getComments(String postId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _comments[postId] ?? [];
  }

  @override
  Future<Comment> addComment(String postId, String body) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final user = _currentUser ?? _mrDavis;
    return Comment(
      id: 'cmt_new_${DateTime.now().millisecondsSinceEpoch}',
      postId: postId,
      userId: user.id,
      userName: user.displayName,
      userRole: user.role,
      body: body,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<List<Announcement>> getAnnouncements() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_announcements);
  }

  @override
  Future<Announcement> createAnnouncement(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = _currentUser ?? _mrDavis;
    return Announcement(
      id: 'ann_new_${DateTime.now().millisecondsSinceEpoch}',
      title: data['title'] as String,
      body: data['body'] as String,
      scope: data['scope'] as String? ?? 'chapter',
      chapterId: user.chapterId,
      chapterName: user.chapterName,
      districtId: user.districtId,
      districtName: user.districtName,
      createdBy: user.id,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<List<FBLAEvent>> getEvents() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_events);
  }

  @override
  Future<FBLAEvent> getEvent(String eventId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _events.firstWhere((e) => e.id == eventId);
  }

  @override
  Future<void> rsvpEvent(String eventId) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<FBLAEvent> createEvent(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = _currentUser ?? _mrDavis;
    return FBLAEvent(
      id: 'event_new_${DateTime.now().millisecondsSinceEpoch}',
      title: data['title'] as String,
      description: data['description'] as String? ?? '',
      location: data['location'] as String? ?? '',
      startDate: data['start_date'] as DateTime,
      endDate: data['end_date'] as DateTime,
      scope: data['scope'] as String? ?? 'chapter',
      chapterId: user.chapterId,
      districtId: user.districtId,
      createdBy: user.id,
    );
  }

  @override
  Future<List<HubItem>> getHubItems({String? query, String? category}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    var items = List.from(_hubItems);
    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      items = items
          .where((item) =>
              (item as HubItem).title.toLowerCase().contains(q) ||
              item.body.toLowerCase().contains(q) ||
              item.category.toLowerCase().contains(q) ||
              item.authorName.toLowerCase().contains(q))
          .toList();
    }
    if (category != null && category != 'All') {
      items = items
          .where((item) =>
              (item as HubItem).category.toLowerCase() == category.toLowerCase())
          .toList();
    }
    return items.cast<HubItem>();
  }

  @override
  Future<HubItem> getHubItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _hubItems.firstWhere((h) => h.id == id);
  }

  @override
  Future<HubItem> createHubItem(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = _currentUser ?? _mrDavis;
    return HubItem(
      id: 'hub_new_${DateTime.now().millisecondsSinceEpoch}',
      title: data['title'] as String,
      body: data['body'] as String,
      category: data['category'] as String? ?? 'Other',
      authorId: user.id,
      authorName: user.displayName,
      filePath: data['file_path'] as String?,
      visibility: data['visibility'] as String? ?? 'members',
      scope: data['scope'] as String? ?? 'chapter',
      chapterId: user.chapterId,
      districtId: user.districtId,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> deleteHubItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<List<Thread>> getThreads() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_threads);
  }

  @override
  Future<List<Message>> getMessages(String threadId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_messageStore[threadId] ?? []);
  }

  @override
  Future<Message> sendMessage(String threadId, String body) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final user = _currentUser ?? _alexStudent;
    final msg = Message(
      id: 'msg_new_${DateTime.now().millisecondsSinceEpoch}',
      threadId: threadId,
      senderId: user.id,
      senderName: user.displayName,
      body: body,
      createdAt: DateTime.now(),
      isMine: true,
    );
    _messageStore[threadId] ??= [];
    _messageStore[threadId]!.add(msg);
    return msg;
  }

  @override
  Future<AppUser> updateProfile(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 700));
    _currentUser = (_currentUser ?? _alexStudent).copyWith(
      displayName: data['display_name'] as String?,
      username: data['username'] as String?,
      bio: data['bio'] as String?,
      school: data['school'] as String?,
      grade: data['grade'] as int?,
      location: data['location'] as String?,
    );
    return _currentUser!;
  }

  @override
  Future<List<FBLABadge>> getBadges(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _badgesForUser(userId);
  }

  @override
  Future<List<Chapter>> getChapters({String? query}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      return _chapters
          .where((c) =>
              c.name.toLowerCase().contains(q) ||
              c.school.toLowerCase().contains(q))
          .toList();
    }
    return List.from(_chapters);
  }

  @override
  Future<List<District>> getDistricts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      District(id: 'district_wa1', name: 'WA District 1', chapters: _chapters),
    ];
  }

  @override
  Future<List<AppUser>> getChapterMembers(String chapterId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [_alexStudent, _ryanKim, _sophieLee];
  }

  @override
  Future<String> generateMemberCode(String chapterId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return 'WEST${DateTime.now().year}';
  }

  @override
  Future<String> generateAdvisorCode(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return 'ADV${DateTime.now().millisecondsSinceEpoch % 10000}';
  }

  @override
  Future<void> switchUser(String userId) async {
    final user = debugUsers.firstWhere(
      (u) => u.id == userId,
      orElse: () => _alexStudent,
    );
    _currentUser = user;
  }
}
