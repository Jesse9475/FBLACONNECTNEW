import 'package:flutter/foundation.dart';
import '../models/badge.dart';
import '../models/user.dart';
import '../models/chapter.dart';
import '../services/i_api_service.dart';

class ProfileProvider extends ChangeNotifier {
  final IApiService api;

  ProfileProvider({required this.api});

  List<FBLABadge> _badges = [];
  List<Chapter> _chapters = [];
  bool _isLoading = false;
  String? _error;
  bool _profileUpdating = false;

  List<FBLABadge> get badges => _badges;
  List<FBLABadge> get earnedBadges => _badges.where((b) => b.isEarned).toList();
  List<FBLABadge> get inProgressBadges =>
      _badges.where((b) => b.isInProgress).toList();
  List<FBLABadge> get availableBadges =>
      _badges.where((b) => !b.isEarned && !b.isInProgress).toList();

  List<Chapter> get chapters => _chapters;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get profileUpdating => _profileUpdating;

  FBLABadge? get nextBadge {
    final inProgress = inProgressBadges;
    if (inProgress.isEmpty) return null;
    return inProgress.first;
  }

  Future<void> loadBadges(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _badges = await api.getBadges(userId);
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<List<Chapter>> searchChapters(String query) async {
    try {
      return await api.getChapters(query: query);
    } catch (_) {
      return [];
    }
  }

  Future<AppUser?> updateProfile(Map<String, dynamic> data) async {
    _profileUpdating = true;
    _error = null;
    notifyListeners();

    try {
      final user = await api.updateProfile(data);
      _profileUpdating = false;
      notifyListeners();
      return user;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _profileUpdating = false;
      notifyListeners();
      return null;
    }
  }

  Future<String?> generateMemberCode(String chapterId) async {
    try {
      return await api.generateMemberCode(chapterId);
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return null;
    }
  }

  Future<List<AppUser>> getChapterMembers(String chapterId) async {
    try {
      return await api.getChapterMembers(chapterId);
    } catch (_) {
      return [];
    }
  }
}
