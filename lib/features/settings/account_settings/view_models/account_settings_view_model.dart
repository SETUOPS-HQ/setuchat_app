import 'package:flutter/foundation.dart';
import '../models/department_model.dart';
import '../models/work_shift_model.dart';

class AccountSettingsViewModel extends ChangeNotifier {
  // 1. Profile Information
  String _name = 'faiaz hasan';
  String get name => _name;

  final String email = 'faiazzhasan@gmail.com';
  final String role = 'ADMIN';
  final String avatarLetter = 'F';

  void updateName(String newName) {
    if (newName.trim().isNotEmpty) {
      _name = newName.trim();
      notifyListeners();
    }
  }

  // 2. Departments
  final List<DepartmentModel> _departments = [
    const DepartmentModel(
      id: 'dept_1',
      name: 'Administration',
      employeeCount: 1,
    ),
  ];
  List<DepartmentModel> get departments => List.unmodifiable(_departments);

  void addDepartment(String name, int employeeCount) {
    if (name.trim().isEmpty) return;
    final newDept = DepartmentModel(
      id: 'dept_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      employeeCount: employeeCount <= 0 ? 1 : employeeCount,
    );
    _departments.add(newDept);
    notifyListeners();
  }

  void removeDepartment(String id) {
    _departments.removeWhere((dept) => dept.id == id);
    notifyListeners();
  }

  // 3. Work Shifts
  final List<WorkShiftModel> _workShifts = [
    const WorkShiftModel(
      id: 'shift_1',
      title: 'Regular Day Shift',
      timeRange: '09:00 AM - 05:00 PM • Active',
      isOnline: true,
    ),
    const WorkShiftModel(
      id: 'shift_2',
      title: 'Evening Support Shift',
      timeRange: '05:00 PM - 01:00 AM',
      isOnline: false,
    ),
  ];
  List<WorkShiftModel> get workShifts => List.unmodifiable(_workShifts);

  // 4. Date & Time Preferences
  String _selectedCountry = 'Select a Country';
  String get selectedCountry => _selectedCountry;

  String _selectedLanguage = 'English (US)';
  String get selectedLanguage => _selectedLanguage;

  String _selectedTimezone = 'Select a Timezone';
  String get selectedTimezone => _selectedTimezone;

  final List<String> availableCountries = const [
    'Select a Country',
    'Bangladesh',
    'United States',
    'United Kingdom',
    'Canada',
    'Australia',
    'Germany',
    'India',
    'Singapore',
    'United Arab Emirates',
  ];

  final List<String> availableLanguages = const [
    'English (US)',
    'English (UK)',
    'Bengali (বাংলা)',
    'Spanish (Español)',
    'French (Français)',
    'Arabic (العربية)',
  ];

  final List<String> availableTimezones = const [
    'Select a Timezone',
    'Asia/Dhaka (GMT+06:00)',
    'America/New_York (EST GMT-05:00)',
    'America/Los_Angeles (PST GMT-08:00)',
    'Europe/London (GMT+00:00)',
    'Europe/Berlin (CET GMT+01:00)',
    'Asia/Kolkata (IST GMT+05:30)',
    'Asia/Dubai (GST GMT+04:00)',
    'Asia/Singapore (SGT GMT+08:00)',
    'Australia/Sydney (AEST GMT+10:00)',
  ];

  void setCountry(String country) {
    _selectedCountry = country;
    notifyListeners();
  }

  void setLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void setTimezone(String timezone) {
    _selectedTimezone = timezone;
    notifyListeners();
  }

  // 5. Security & Passwords
  bool _obscureCurrentPassword = true;
  bool get obscureCurrentPassword => _obscureCurrentPassword;

  bool _obscureNewPassword = true;
  bool get obscureNewPassword => _obscureNewPassword;

  bool _obscureConfirmPassword = true;
  bool get obscureConfirmPassword => _obscureConfirmPassword;

  void toggleObscureCurrentPassword() {
    _obscureCurrentPassword = !_obscureCurrentPassword;
    notifyListeners();
  }

  void toggleObscureNewPassword() {
    _obscureNewPassword = !_obscureNewPassword;
    notifyListeners();
  }

  void toggleObscureConfirmPassword() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  String? validateAndUpdatePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) {
    if (currentPassword.isEmpty) {
      return 'Please enter your current password';
    }
    if (newPassword.isEmpty) {
      return 'Please enter a new password';
    }
    if (newPassword.length < 8) {
      return 'New password must be at least 8 characters';
    }
    if (newPassword != confirmPassword) {
      return 'New password and confirm password do not match';
    }

    notifyListeners();
    return null; // Null means success
  }
}
