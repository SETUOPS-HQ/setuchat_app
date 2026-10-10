import 'package:flutter/foundation.dart';

class SettingsViewModel extends ChangeNotifier {
  final String userName = 'Faiaz Hasan';
  final String userEmail = 'faiaz@setuops.com';
  final String userRole = 'Super Admin';
  final String workspaceName = 'Setu Business Hub';
  final String planTier = 'Pro Plan';
  final String appVersion = 'Version 1.2.0 • Build 2026.10';

  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;

  bool _soundEnabled = true;
  bool get soundEnabled => _soundEnabled;

  void toggleNotifications() {
    _notificationsEnabled = !_notificationsEnabled;
    notifyListeners();
  }

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  Future<void> logout() async {
    // Session logout logic can be expanded here
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    // Account deletion logic can be expanded here
    notifyListeners();
  }
}
