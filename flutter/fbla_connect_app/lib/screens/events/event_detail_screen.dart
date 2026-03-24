import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/event.dart';
import '../../providers/events_provider.dart';
import '../../theme/colors.dart';

class EventDetailScreen extends StatefulWidget {
  final String eventId;
  const EventDetailScreen({super.key, required this.eventId});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  FBLAEvent? _event;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final events = context.read<EventsProvider>().events;
    try {
      _event = events.firstWhere((e) => e.id == widget.eventId);
      setState(() {});
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final eventsP = context.watch<EventsProvider>();
    final event = eventsP.events.where((e) => e.id == widget.eventId).firstOrNull ?? _event;

    if (event == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: FBLAColors.primary)));
    }

    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Event details', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Hero gradient banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(gradient: FBLAColors.blueGradient),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 14, color: FBLAColors.lightBlue),
                            const SizedBox(width: 6),
                            Text(event.dateRangeLabel, style: const TextStyle(fontSize: 13, color: FBLAColors.lightBlue)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 14, color: FBLAColors.lightBlue),
                            const SizedBox(width: 6),
                            Text(event.location, style: const TextStyle(fontSize: 13, color: FBLAColors.lightBlue)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('About this event', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(event.description, style: const TextStyle(fontSize: 14, height: 1.6, color: FBLAColors.textPrimary)),
                        if (event.rubricUrl != null) ...[
                          const SizedBox(height: 16),
                          TextButton.icon(
                            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Opening rubric...'))),
                            icon: const Icon(Icons.open_in_new, size: 16),
                            label: const Text('View scoring rubric'),
                            style: TextButton.styleFrom(foregroundColor: FBLAColors.secondaryBlue),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: MediaQuery.of(context).padding.bottom + 12),
            decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: FBLAColors.border, width: 0.5))),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => context.read<EventsProvider>().toggleRsvp(event.id),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: event.isRegistered ? FBLAColors.success : FBLAColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(event.isRegistered ? '✓ Registered' : 'Register for event', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
