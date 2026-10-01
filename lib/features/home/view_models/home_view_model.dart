import '../../../../core/base/base_view_model.dart';

class HomeViewModel extends BaseViewModel {
  String _selectedFilter = 'Today';
  String get selectedFilter => _selectedFilter;

  final List<String> filterOptions = const [
    'Today',
    'Yesterday',
    'Last 7 days',
    'Last 30 days',
  ];

  int _remainingCredits = 300;
  int get remainingCredits => _remainingCredits;

  bool _isTrialExpired = true;
  bool get isTrialExpired => _isTrialExpired;

  int _trialDaysLeft = 30;
  int get trialDaysLeft => _trialDaysLeft;

  double _quotaUsage = 0.001; // 0.1% as shown in web screenshot
  double get quotaUsage => _quotaUsage;

  String get quotaUsagePercent => '${(_quotaUsage * 100).toStringAsFixed(1)}%';

  void toggleTrialStatus() {
    _isTrialExpired = !_isTrialExpired;
    notifyListeners();
  }

  void setTrialExpired(bool expired) {
    _isTrialExpired = expired;
    notifyListeners();
  }

  void setTrialDaysLeft(int days) {
    _trialDaysLeft = days;
    notifyListeners();
  }

  void setQuotaUsage(double usage) {
    _quotaUsage = usage;
    notifyListeners();
  }

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning,';
    } else if (hour < 17) {
      return 'Good afternoon,';
    } else {
      return 'Good evening,';
    }
  }

  final String userName = 'Faiaz Hasan';

  void setFilter(String filter) {
    if (_selectedFilter != filter) {
      _selectedFilter = filter;
      notifyListeners();
    }
  }

  void updateCredits(int credits) {
    _remainingCredits = credits;
    notifyListeners();
  }
}
