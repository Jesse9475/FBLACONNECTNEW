import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/events_provider.dart';
import '../../router/route_paths.dart';
import '../../theme/colors.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/fbla_app_bar.dart';
import '../../widgets/role_gate.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventsProvider>().loadEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final eventsP = context.watch<EventsProvider>();
    final featured = eventsP.featuredEvent;
    final byMonth = eventsP.eventsByMonth;

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: FBLAAppBar(
        title: 'Events',
        actions: [
          RoleGate(
            minimumRole: UserRole.chapterAdvisor,
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: () => context.push(Routes.newEvent),
            ),
          ),
        ],
      ),
      body: eventsP.isLoading
          ? const Center(child: CircularProgressIndicator(color: FBLAColors.primary))
          : eventsP.events.isEmpty
              ? EmptyState(icon: Icons.event_busy, title: 'No events', subtitle: 'Check back soon for upcoming events.')
              : RefreshIndicator(
                  onRefresh: () => context.read<EventsProvider>().loadEvents(),
                  color: FBLAColors.primary,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (featured != null) ...[
                        _EventHeroCard(
                          event: featured,
                          onRegister: () => context.read<EventsProvider>().toggleRsvp(featured.id),
                          onDetails: () => context.push(Routes.eventDetailPath(featured.id)),
                        ),
                        const SizedBox(height: 20),
                      ],
                      ...byMonth.entries.map((entry) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entry.key, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary, letterSpacing: 0.3)),
                          const SizedBox(height: 8),
                          ...entry.value.where((e) => e != featured).map((event) => _EventListTile(
                            event: event,
                            onTap: () => context.push(Routes.eventDetailPath(event.id)),
                          )),
                          const SizedBox(height: 12),
                        ],
                      )),
                    ],
                  ),
                ),
    );
  }
}

class _EventHeroCard extends StatelessWidget {
  final event;
  final VoidCallback onRegister;
  final VoidCallback onDetails;

  const _EventHeroCard({required this.event, required this.onRegister, required this.onDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: FBLAColors.blueGradient,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('FEATURED EVENT', style: TextStyle(fontSize: 9, color: FBLAColors.accent, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const SizedBox(height: 6),
          Text(event.title, style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('${event.dateRangeLabel} · ${event.location}', style: const TextStyle(fontSize: 12, color: FBLAColors.lightBlue)),
          const Spacer(),
          Row(
            children: [
              _HeroChip(
                label: '${event.daysAway} days away',
                onTap: null,
                outlined: true,
              ),
              const SizedBox(width: 8),
              _HeroChip(
                label: event.isRegistered ? 'Registered ✓' : 'Register',
                onTap: onRegister,
                isAccent: true,
              ),
              const SizedBox(width: 8),
              _HeroChip(label: 'Details', onTap: onDetails, outlined: true),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isAccent;
  final bool outlined;

  const _HeroChip({required this.label, this.onTap, this.isAccent = false, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isAccent ? FBLAColors.accent : Colors.white.withOpacity(outlined ? 0.15 : 0),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isAccent ? FBLAColors.primary : Colors.white,
          ),
        ),
      ),
    );
  }
}

class _EventListTile extends StatelessWidget {
  final event;
  final VoidCallback onTap;

  const _EventListTile({required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.border, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: FBLAColors.border, width: 0.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${event.startDate.day}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: FBLAColors.primary),
                  ),
                  Text(
                    _monthAbbr(event.startDate.month),
                    style: const TextStyle(fontSize: 9, color: FBLAColors.secondaryBlue, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  Text('${event.location} · ${event.daysAway} days away', style: const TextStyle(fontSize: 10, color: FBLAColors.textSecondary)),
                ],
              ),
            ),
            if (event.isRegistered)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: FBLAColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('Registered', style: TextStyle(fontSize: 10, color: FBLAColors.success, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }

  static String _monthAbbr(int m) {
    const months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    return months[m - 1];
  }
}
