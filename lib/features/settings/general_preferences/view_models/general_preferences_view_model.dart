import 'package:flutter/material.dart';
import 'package:setuchat/features/settings/general_preferences/models/business_model_archetype.dart';

class GeneralPreferencesViewModel extends ChangeNotifier {
  // 1. Workspace Profile
  String _companyLegalName = 'softvence';
  String _brandDisplayName = 'softvence';
  String _customDomain = '';
  String _industryCategory = 'E-commerce & Retail';

  final List<String> _industryOptions = const [
    'E-commerce & Retail',
    'Healthcare & Clinics',
    'Agencies & Consultancies',
    'Salons & Wellness',
    'Education & Coaching',
    'Real Estate & Properties',
    'Food, Grocery & Restaurants',
    'Software & Technology',
    'General Services',
  ];

  // 2. Localization & Regional Formats
  String _defaultAiLanguage = 'বাংলা (Bangla) - Default';
  final List<String> _aiLanguageOptions = const [
    'বাংলা (Bangla) - Default',
    'English (US)',
    'English (UK)',
    'বাংলিশ (Banglish)',
    'العربية (Arabic)',
  ];

  String _defaultCurrency = 'BDT (৳) - Bangladeshi Taka';
  final List<String> _currencyOptions = const [
    'BDT (৳) - Bangladeshi Taka',
    'USD (\$) - US Dollar',
    'EUR (€) - Euro',
    'GBP (£) - British Pound',
    'INR (₹) - Indian Rupee',
  ];

  String _currencySymbol = '৳';

  // 3. Business Model Archetype
  BusinessModelArchetype _selectedArchetype =
      BusinessModelArchetype.physicalRetail;

  // 4. Operating Schedule
  final Set<String> _selectedWorkingDays = {
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  };
  final List<String> _allWeekDays = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  TimeOfDay _businessHoursStart = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _businessHoursEnd = const TimeOfDay(hour: 22, minute: 0);

  // 5. SLA & Escalation Targets
  int _targetResponseMinutes = 0;
  int _targetResponseSeconds = 15;
  int _criticalBreachMinutes = 1;
  int _criticalBreachSeconds = 0;

  bool _isSaving = false;

  // Getters
  String get companyLegalName => _companyLegalName;
  String get brandDisplayName => _brandDisplayName;
  String get customDomain => _customDomain;
  String get industryCategory => _industryCategory;
  List<String> get industryOptions => _industryOptions;

  String get defaultAiLanguage => _defaultAiLanguage;
  List<String> get aiLanguageOptions => _aiLanguageOptions;
  String get defaultCurrency => _defaultCurrency;
  List<String> get currencyOptions => _currencyOptions;
  String get currencySymbol => _currencySymbol;

  BusinessModelArchetype get selectedArchetype => _selectedArchetype;

  Set<String> get selectedWorkingDays => _selectedWorkingDays;
  List<String> get allWeekDays => _allWeekDays;
  TimeOfDay get businessHoursStart => _businessHoursStart;
  TimeOfDay get businessHoursEnd => _businessHoursEnd;

  int get targetResponseMinutes => _targetResponseMinutes;
  int get targetResponseSeconds => _targetResponseSeconds;
  int get criticalBreachMinutes => _criticalBreachMinutes;
  int get criticalBreachSeconds => _criticalBreachSeconds;

  bool get isSaving => _isSaving;

  // Setters & Actions
  void setCompanyLegalName(String val) {
    _companyLegalName = val;
    notifyListeners();
  }

  void setBrandDisplayName(String val) {
    _brandDisplayName = val;
    notifyListeners();
  }

  void setCustomDomain(String val) {
    _customDomain = val;
    notifyListeners();
  }

  void setIndustryCategory(String val) {
    _industryCategory = val;
    notifyListeners();
  }

  void setDefaultAiLanguage(String val) {
    _defaultAiLanguage = val;
    notifyListeners();
  }

  void setDefaultCurrency(String val) {
    _defaultCurrency = val;
    // Automatically adjust symbol based on selected currency
    if (val.contains('৳') || val.contains('BDT')) {
      _currencySymbol = '৳';
    } else if (val.contains('\$') || val.contains('USD')) {
      _currencySymbol = '\$';
    } else if (val.contains('€') || val.contains('EUR')) {
      _currencySymbol = '€';
    } else if (val.contains('£') || val.contains('GBP')) {
      _currencySymbol = '£';
    } else if (val.contains('₹') || val.contains('INR')) {
      _currencySymbol = '₹';
    }
    notifyListeners();
  }

  void setCurrencySymbol(String val) {
    _currencySymbol = val;
    notifyListeners();
  }

  void setSelectedArchetype(BusinessModelArchetype archetype) {
    _selectedArchetype = archetype;
    notifyListeners();
  }

  void toggleWorkingDay(String day) {
    if (_selectedWorkingDays.contains(day)) {
      if (_selectedWorkingDays.length > 1) {
        _selectedWorkingDays.remove(day);
      }
    } else {
      _selectedWorkingDays.add(day);
    }
    notifyListeners();
  }

  void setBusinessHoursStart(TimeOfDay time) {
    _businessHoursStart = time;
    notifyListeners();
  }

  void setBusinessHoursEnd(TimeOfDay time) {
    _businessHoursEnd = time;
    notifyListeners();
  }

  void setTargetResponseSLA(int minutes, int seconds) {
    _targetResponseMinutes = minutes;
    _targetResponseSeconds = seconds;
    notifyListeners();
  }

  void setCriticalBreachThreshold(int minutes, int seconds) {
    _criticalBreachMinutes = minutes;
    _criticalBreachSeconds = seconds;
    notifyListeners();
  }

  Future<void> savePreferences() async {
    _isSaving = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    _isSaving = false;
    notifyListeners();
  }
}
