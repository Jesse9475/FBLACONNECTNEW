import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/feed_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/fbla_app_bar.dart';
import '../../widgets/post_card.dart';
import '../../widgets/role_gate.dart';
import '../../widgets/empty_state.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FeedProvider>().loadFeed();
    });
  }

  @override
  Widget build(BuildContext context) {
    final feed = context.watch<FeedProvider>();
    final announcements = feed.announcements;
    final posts = feed.posts;

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: const FBLAAppBar(),
      body: RefreshIndicator(
        onRefresh: () => context.read<FeedProvider>().loadFeed(),
        color: FBLAColors.primary,
        child: feed.isLoading && posts.isEmpty
            ? const Center(child: CircularProgressIndicator(color: FBLAColors.primary))
            : CustomScrollView(
                slivers: [
                  // Announcements carousel
                  if (announcements.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 16, 16, 10),
                            child: Text(
                              'Announcements',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: FBLAColors.textSecondary,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 110,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: announcements.length,
                              itemBuilder: (_, i) => AnnouncementCard(
                                announcement: announcements[i],
                                index: i,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
                            child: Text(
                              'Chapter feed',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: FBLAColors.textSecondary,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Posts
                  posts.isEmpty && !feed.isLoading
                      ? SliverFillRemaining(
                          child: EmptyState(
                            icon: Icons.article_outlined,
                            title: 'No posts yet',
                            subtitle: 'Your chapter feed will appear here.',
                          ),
                        )
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (_, i) {
                              final post = posts[i];
                              return PostCard(
                                post: post,
                                onTap: () => context.push(Routes.postDetailPath(post.id)),
                                onLike: () => context.read<FeedProvider>().toggleLike(post.id),
                              );
                            },
                            childCount: posts.length,
                          ),
                        ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ],
              ),
      ),
      floatingActionButton: RoleGate(
        minimumRole: UserRole.chapterAdvisor,
        child: FloatingActionButton(
          onPressed: () => context.push(Routes.newPost),
          backgroundColor: FBLAColors.primary,
          child: const Icon(Icons.edit, color: Colors.white),
        ),
      ),
    );
  }
}
