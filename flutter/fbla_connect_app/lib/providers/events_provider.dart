import 'package:flutter/foundation.dart';
import '../models/event.dart';
import '../services/i_api_service.dart';

class EventsProvider extends ChangeNotifier {
  final IApiService api;

  EventsProvider({required this.api});

  List<FBLAEvent> _events = [];
  bool _isLoading = false;
  String? _error;

  List<FBLAEvent> get events => _events;
  bool get isLoading => _isLoading;
  String? get error => _error;

  FBLAEvent? get featuredEvent {
    final upcoming = _events.where((e) => e.daysAway >= 0).toList();
    if (upcoming.isEmpty) return null;
    final featured = upcoming.where((e) => e.isFeatured).toList();
    return featured.isNotEmpty ? featured.first : upcoming.first;
  }

  List<FBLAEvent> get upcomingEvents {
    return _events.where((e) => e.daysAway >= 0).toList()
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
  }

  /// Events grouped by month label ("March 2026", "April 2026", etc.)
  Map<String, List<FBLAEvent>> get eventsByMonth {
    final grouped = <String, List<FBLAEvent>>{};
    for (final e in upcomingEvents) {
      final key = '${_monthName(e.startDate.month)} ${e.startDate.year}';
      grouped.putIfAbsent(key, () => []).add(e);
    }
    return grouped;
  }

  static String _monthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  Future<void> loadEvents() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _events = await api.getEvents();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleRsvp(String eventId) async {
    final idx = _events.indexWhere((e) => e.id == eventId);
    if (idx == -1) return;

    final event = _events[idx];
    _events[idx] = event.copyWith(isRegistered: !event.isRegistered);
    notifyListeners();

    try {
      await api.rsvpEvent(eventId);
    } catch (_) {
      _events[idx] = event;
      notifyListeners();
    }
  }

  Future<FBLAEvent?> createEvent(Map<String, dynamic> data) async {
    try {
      final event = await api.createEvent(data);
      _events.insert(0, event);
      notifyListeners();
      return event;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return null;
    }
  }
}
