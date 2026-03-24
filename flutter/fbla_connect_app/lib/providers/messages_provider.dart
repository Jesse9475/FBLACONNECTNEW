import 'package:flutter/foundation.dart';
import '../models/thread.dart';
import '../models/message.dart';
import '../services/i_api_service.dart';

class MessagesProvider extends ChangeNotifier {
  final IApiService api;

  MessagesProvider({required this.api});

  List<Thread> _threads = [];
  final Map<String, List<Message>> _messages = {};
  bool _isLoading = false;
  String? _error;

  List<Thread> get threads => _threads;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get totalUnread =>
      _threads.fold(0, (sum, t) => sum + t.unreadCount);

  List<Message> messagesFor(String threadId) => _messages[threadId] ?? [];

  Future<void> loadThreads() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _threads = await api.getThreads();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMessages(String threadId) async {
    try {
      final msgs = await api.getMessages(threadId);
      _messages[threadId] = msgs;
      notifyListeners();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }
  }

  Future<void> sendMessage(String threadId, String body) async {
    try {
      final msg = await api.sendMessage(threadId, body);
      _messages[threadId] ??= [];
      _messages[threadId]!.add(msg);

      // Update thread last message
      final idx = _threads.indexWhere((t) => t.id == threadId);
      if (idx != -1) {
        final thread = _threads[idx];
        _threads[idx] = Thread(
          id: thread.id,
          isGroupChat: thread.isGroupChat,
          isPinned: thread.isPinned,
          name: thread.name,
          members: thread.members,
          lastMessage: body,
          lastSenderName: 'You',
          lastMessageAt: DateTime.now(),
          unreadCount: 0,
        );
      }

      notifyListeners();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
    }
  }
}
