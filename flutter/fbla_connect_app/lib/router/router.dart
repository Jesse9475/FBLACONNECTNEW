import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/auth/phone_entry_screen.dart';
import '../screens/auth/sms_verify_screen.dart';
import '../screens/auth/role_selection_screen.dart';
import '../screens/onboarding/member/name_avatar_screen.dart';
import '../screens/onboarding/member/school_grade_screen.dart';
import '../screens/onboarding/member/chapter_code_screen.dart';
import '../screens/onboarding/member/interests_screen.dart';
import '../screens/onboarding/member/member_tour_screen.dart';
import '../screens/onboarding/advisor/advisor_code_screen.dart';
import '../screens/onboarding/advisor/verify_credentials_screen.dart';
import '../screens/onboarding/advisor/advisor_tour_screen.dart';
import '../screens/feed/feed_screen.dart';
import '../screens/feed/post_detail_screen.dart';
import '../screens/feed/new_post_screen.dart';
import '../screens/messages/conversations_screen.dart';
import '../screens/messages/chat_screen.dart';
import '../screens/events/events_screen.dart';
import '../screens/events/event_detail_screen.dart';
import '../screens/events/new_event_screen.dart';
import '../screens/hub/hub_screen.dart';
import '../screens/hub/resource_detail_screen.dart';
import '../screens/hub/new_resource_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/settings_screen.dart';
import '../screens/profile/admin_panel_screen.dart';
import '../screens/profile/badge_detail_screen.dart';
import '../widgets/fbla_bottom_nav.dart';
import 'route_paths.dart';

final _feedKey = GlobalKey<NavigatorState>(debugLabel: 'feedNav');
final _messagesKey = GlobalKey<NavigatorState>(debugLabel: 'messagesNav');
final _eventsKey = GlobalKey<NavigatorState>(debugLabel: 'eventsNav');
final _hubKey = GlobalKey<NavigatorState>(debugLabel: 'hubNav');
final _profileKey = GlobalKey<NavigatorState>(debugLabel: 'profileNav');

GoRouter buildRouter(AuthProvider authProvider) {
  return GoRouter(
    initialLocation: Routes.welcome,
    refreshListenable: authProvider,
    redirect: (context, state) {
      final auth = context.read<AuthProvider>();
      final isAuth = auth.isAuthenticated;
      final loc = state.uri.toString();

      final isOnAuthRoute = loc.startsWith('/welcome') ||
          loc.startsWith('/phone') ||
          loc.startsWith('/verify') ||
          loc.startsWith('/role-select') ||
          loc.startsWith('/onboarding');

      if (!isAuth && !isOnAuthRoute) return Routes.welcome;
      if (isAuth && isOnAuthRoute) return Routes.feed;
      return null;
    },
    routes: [
      // Auth routes
      GoRoute(path: Routes.welcome, builder: (_, __) => const WelcomeScreen()),
      GoRoute(path: Routes.phoneEntry, builder: (_, __) => const PhoneEntryScreen()),
      GoRoute(path: Routes.smsVerify, builder: (_, __) => const SmsVerifyScreen()),
      GoRoute(path: Routes.roleSelect, builder: (_, __) => const RoleSelectionScreen()),

      // Member onboarding
      GoRoute(path: Routes.memberName, builder: (_, __) => const NameAvatarScreen()),
      GoRoute(path: Routes.memberSchool, builder: (_, __) => const SchoolGradeScreen()),
      GoRoute(path: Routes.memberChapter, builder: (_, __) => const ChapterCodeScreen()),
      GoRoute(path: Routes.memberInterests, builder: (_, __) => const InterestsScreen()),
      GoRoute(path: Routes.memberTour, builder: (_, __) => const MemberTourScreen()),

      // Advisor onboarding
      GoRoute(path: Routes.advisorCode, builder: (_, __) => const AdvisorCodeScreen()),
      GoRoute(path: Routes.advisorVerify, builder: (_, __) => const VerifyCredentialsScreen()),
      GoRoute(path: Routes.advisorTour, builder: (_, __) => const AdvisorTourScreen()),

      // Main app shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNav(navigationShell: navigationShell);
        },
        branches: [
          // Feed branch
          StatefulShellBranch(
            navigatorKey: _feedKey,
            routes: [
              GoRoute(
                path: Routes.feed,
                builder: (_, __) => const FeedScreen(),
                routes: [
                  GoRoute(
                    path: 'post/:postId',
                    builder: (_, state) => PostDetailScreen(
                      postId: state.pathParameters['postId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'new',
                    builder: (_, __) => const NewPostScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Messages branch
          StatefulShellBranch(
            navigatorKey: _messagesKey,
            routes: [
              GoRoute(
                path: Routes.messages,
                builder: (_, __) => const ConversationsScreen(),
                routes: [
                  GoRoute(
                    path: ':threadId',
                    builder: (_, state) => ChatScreen(
                      threadId: state.pathParameters['threadId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Events branch
          StatefulShellBranch(
            navigatorKey: _eventsKey,
            routes: [
              GoRoute(
                path: Routes.events,
                builder: (_, __) => const EventsScreen(),
                routes: [
                  GoRoute(
                    path: ':eventId',
                    builder: (_, state) => EventDetailScreen(
                      eventId: state.pathParameters['eventId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'new',
                    builder: (_, __) => const NewEventScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Hub branch
          StatefulShellBranch(
            navigatorKey: _hubKey,
            routes: [
              GoRoute(
                path: Routes.hub,
                builder: (_, __) => const HubScreen(),
                routes: [
                  GoRoute(
                    path: ':itemId',
                    builder: (_, state) => ResourceDetailScreen(
                      itemId: state.pathParameters['itemId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'new',
                    builder: (_, __) => const NewResourceScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Profile branch
          StatefulShellBranch(
            navigatorKey: _profileKey,
            routes: [
              GoRoute(
                path: Routes.profile,
                builder: (_, __) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (_, __) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (_, __) => const SettingsScreen(),
                  ),
                  GoRoute(
                    path: 'admin',
                    builder: (_, __) => const AdminPanelScreen(),
                  ),
                  GoRoute(
                    path: 'badges',
                    builder: (_, __) => const BadgeDetailScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class ScaffoldWithBottomNav extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithBottomNav({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: FBLABottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
