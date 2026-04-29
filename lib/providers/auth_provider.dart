import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _db = FirestoreService();

  // Starts as unknown — resolves once Firebase auth stream fires
  AuthStatus _status = AuthStatus.unknown;
  UserModel? _userModel;
  String? _errorMessage;
  bool _loading = false;

  AuthStatus get status => _status;
  UserModel? get userModel => _userModel;
  String? get errorMessage => _errorMessage;
  bool get loading => _loading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  AuthProvider() {
    debugPrint('🔐 AuthProvider created — listening to auth stream');
    // Firebase auth stream fires immediately with current user (or null)
    _authService.authStateChanges.listen(
      _onAuthStateChanged,
      onError: (e) {
        debugPrint('❌ Auth stream error: $e');
        _status = AuthStatus.unauthenticated;
        notifyListeners();
      },
    );
  }

  // ── Auth state listener ──────────────────────────────────────────────────
  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    debugPrint('🔄 _onAuthStateChanged: ${firebaseUser?.uid ?? 'null'}');

    if (firebaseUser == null) {
      _status = AuthStatus.unauthenticated;
      _userModel = null;
      notifyListeners();
      return;
    }

    // User is signed in — fetch their Firestore profile
    _status = AuthStatus.authenticated;

    try {
      _userModel = await _db.getUser(firebaseUser.uid);
    } catch (e) {
      debugPrint('⚠️ Could not fetch Firestore user: $e');
    }

    // Fallback if Firestore doc is missing or fetch failed
    _userModel ??= UserModel(
      uid: firebaseUser.uid,
      name: firebaseUser.displayName ?? 'User',
      email: firebaseUser.email ?? '',
      createdAt: DateTime.now(),
    );

    debugPrint('✅ Auth resolved → authenticated as ${_userModel!.name}');
    notifyListeners();
  }

  // ── Sign Up ──────────────────────────────────────────────────────────────
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.signUp(
      name: name,
      email: email,
      password: password,
    );

    _setLoading(false);

    if (!result.isSuccess) {
      _errorMessage = result.errorMessage;
      notifyListeners();
      debugPrint('❌ SignUp failed: ${result.errorMessage}');
      return false;
    }

    debugPrint('✅ SignUp successful');
    return true;
  }

  // ── Sign In ──────────────────────────────────────────────────────────────
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.signIn(
      email: email,
      password: password,
    );

    _setLoading(false);

    if (!result.isSuccess) {
      _errorMessage = result.errorMessage;
      notifyListeners();
      debugPrint('❌ SignIn failed: ${result.errorMessage}');
      return false;
    }

    debugPrint('✅ SignIn successful');
    return true;
  }

  // ── Password Reset ───────────────────────────────────────────────────────
  Future<bool> sendPasswordReset(String email) async {
    _setLoading(true);
    _clearError();

    final result = await _authService.sendPasswordReset(email);

    _setLoading(false);

    if (!result.isSuccess) {
      _errorMessage = result.errorMessage;
      notifyListeners();
      return false;
    }
    return true;
  }

  // ── Sign Out ─────────────────────────────────────────────────────────────
  Future<void> signOut() async {
    debugPrint('👋 Signing out');
    await _authService.signOut();
    // _onAuthStateChanged will fire automatically with null
  }

  // ── Update profile in Firestore ──────────────────────────────────────────
  Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    if (_userModel == null) return;
    try {
      await _db.updateUser(_userModel!.uid, {'name': name, 'email': email});
      _userModel = _userModel!.copyWith(name: name, email: email);
      notifyListeners();
    } catch (e) {
      debugPrint('❌ updateProfile error: $e');
    }
  }

  // ── Helpers ──────────────────────────────────────────────────────────────
  void _setLoading(bool val) {
    _loading = val;
    notifyListeners();
  }

  void _clearError() => _errorMessage = null;

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
