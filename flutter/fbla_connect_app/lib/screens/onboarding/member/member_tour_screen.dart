import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';

const _tourSlides = [
  _TourSlide(
    icon: Icons.home,
    title: 'Your Feed',
    description: 'See announcements and posts from your chapter and district. Like posts to show your support.',
  ),
  _TourSlide(
    icon: Icons.chat_bubble_outline,
    title: 'Messages',
    description: 'Connect with your chapter advisor and fellow members. Your advisor is always pinned at the top.',
  ),
  _TourSlide(
    icon: Icons.calendar_month_outlined,
    title: 'Events',
    description: 'Stay up to date on upcoming competitions, workshops, and chapter events. Register with one tap.',
  ),
  _TourSlide(
    icon: Icons.folder_outlined,
    title: 'Resource Hub',
    description: 'Study guides, templates, and resources from your advisors — all in one place.',
  ),
  _TourSlide(
    icon: Icons.person_outline,
    title: 'Your Profile',
    description: 'Track your achievements, badges, and progress as an FBLA member.',
  ),
];

class _TourSlide {
  final IconData icon;
  final String title;
  final String description;

  const _TourSlide({required this.icon, required this.title, required this.description});
}

class MemberTourScreen extends StatefulWidget {
  const MemberTourScreen({super.key});

  @override
  State<MemberTourScreen> createState() => _MemberTourScreenState();
}

class _MemberTourScreenState extends State<MemberTourScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _tourSlides.length - 1;
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip', style: TextStyle(color: FBLAColors.textSecondary)),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _tourSlides.length,
                  onPageChanged: (i) => setState(() => _currentPage = i),
                  itemBuilder: (_, i) {
                    final slide = _tourSlides[i];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: FBLAColors.paleBlue,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(slide.icon, size: 48, color: FBLAColors.primary),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          slide.title,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          slide.description,
                          style: const TextStyle(fontSize: 15, color: FBLAColors.textSecondary, height: 1.5),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  },
                ),
              ),
              // Dot indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_tourSlides.length, (i) => Container(
                  width: i == _currentPage ? 20 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _currentPage ? FBLAColors.primary : FBLAColors.bgTertiary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                )),
              ),
              const SizedBox(height: 32),
              FBLAButton(
                text: isLast ? 'Get started!' : 'Next',
                isFullWidth: true,
                onPressed: isLast
                    ? _finish
                    : () => _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _finish() {
    context.read<AuthProvider>().completeOnboarding({'onboarding_done': true});
    context.go(Routes.feed);
  }
}
