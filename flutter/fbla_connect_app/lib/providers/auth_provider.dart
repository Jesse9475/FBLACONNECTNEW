import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/i_api_service.dart';

enum AuthState {
  unauthenticated,
  sendingCode,
  waitingForCode,
  verifying,
  onboarding,
  authenticated,
}

class AuthProvider extends ChangeNotifier {
  final IApiService api;

  AuthProvider({required this.api});

  AuthState _state = AuthState.unauthenticated;
  AppUser? _currentUser;
  String? _pendingPhone;
  String? _error;
  bool _isNewUser = false;

  AuthState get state => _state;
  AppUser? get currentUser => _currentUser;
  String? get pendingPhone => _pendingPhone;
  String? get error => _error;
  bool get isNewUser => _isNewUser;
  bool get isAuthenticated => _state == AuthState.authenticated;

  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Send SMS code to phone number
  Future<void> sendCode(String phone) async {
    _state = AuthState.sendingCode;
    _error = null;
    _pendingPhone = phone;
    notifyListeners();

    try {
      await api.signInWithPhone(phone);
      _state = AuthState.waitingForCode;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _state = AuthState.unauthenticated;
    }
    notifyListeners();
  }

  /// Verify the 6-digit SMS code
  Future<bool> verifyCode(String code) async {
    _state = AuthState.verifying;
    _error = null;
    notifyListeners();

    try {
      final user = await api.verifyCode(_pendingPhone ?? '', code);
      _currentUser = user;

      // If displayName is empty, user is new
      _isNewUser = user.displayName.isEmpty;
      _state = _isNewUser ? AuthState.onboarding : AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _state = AuthState.waitingForCode;
      notifyListeners();
      return false;
    }
  }

  /// Google OAuth sign-in
  Future<void> signInWithGoogle() async {
    _error = null;
    _state = AuthState.verifying;
    notifyListeners();

    try {
      final user = await api.googleSignIn();
      _currentUser = user;
      _isNewUser = user.displayName.isEmpty;
      _state = _isNewUser ? AuthState.onboarding : AuthState.authenticated;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _state = AuthState.unauthenticated;
    }
    notifyListeners();
  }

  /// Complete onboarding for new users
  Future<void> completeOnboarding(Map<String, dynamic> data) async {
    _error = null;
    notifyListeners();

    try {
      final user = await api.completeOnboarding(data);
      _currentUser = user;
      _state = AuthState.authenticated;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }
    notifyListeners();
  }

  /// Update current user's role (from onboarding)
  void setRole(UserRole role) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(role: role);
      notifyListeners();
    }
  }

  void setOnboardingState() {
    _state = AuthState.onboarding;
    notifyListeners();
  }

  Future<void> signOut() async {
    await api.signOut();
    _state = AuthState.unauthenticated;
    _currentUser = null;
    _pendingPhone = null;
    _error = null;
    notifyListeners();
  }

  /// Debug: switch to a different mock user
  Future<void> switchUser(String userId) async {
    await api.switchUser(userId);
    _currentUser = await api.getCurrentUser();
    _state = AuthState.authenticated;
    notifyListeners();
  }

  List<AppUser> get debugUsers => api.debugUsers;
}
