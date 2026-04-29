import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  // Profile — synced from Firestore via AuthProvider
  String _name = 'User';
  String _email = '';
  String _uid = '';

  // Preferences — local only
  String _currency = 'USD';
  String _language = 'English';
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _biometricEnabled = false;

  String get name => _name;
  String get email => _email;
  String get uid => _uid;
  String get currency => _currency;
  String get language => _language;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get darkMode => _darkMode;
  bool get biometricEnabled => _biometricEnabled;

  String get initials {
    final parts = _name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return _name.isNotEmpty ? _name[0].toUpperCase() : 'U';
  }

  /// Called when Firebase auth state resolves with a real user.
  void syncFromFirestore(UserModel user) {
    _name = user.name;
    _email = user.email;
    _uid = user.uid;
    notifyListeners();
  }

  /// Called on logout.
  void reset() {
    _name = 'User';
    _email = '';
    _uid = '';
    notifyListeners();
  }

  void updateProfile({required String name, required String email}) {
    _name = name;
    _email = email;
    notifyListeners();
  }

  void toggleNotifications(bool val) {
    _notificationsEnabled = val;
    notifyListeners();
  }

  void toggleDarkMode(bool val) {
    _darkMode = val;
    notifyListeners();
  }

  void toggleBiometric(bool val) {
    _biometricEnabled = val;
    notifyListeners();
  }

  void setCurrency(String val) {
    _currency = val;
    notifyListeners();
  }

  void setLanguage(String val) {
    _language = val;
    notifyListeners();
  }
}
