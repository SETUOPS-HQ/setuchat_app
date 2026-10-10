import 'package:flutter/material.dart';
import '../models/payment_submission_model.dart';
import '../models/pricing_plan_model.dart';
import '../models/workspace_quota_model.dart';

class BillingPaymentsViewModel extends ChangeNotifier {
  String _currentPlanName = 'Enterprise Scale';
  int _currentPlanPrice = 24999;
  String _currentPlanDescription =
      'Custom omnichannel AI infrastructure, multi-warehouse dispatch & dedicated SLA.';
  String _currentPlanStatus = 'TRIAL_EXPIRED';
  bool _isYearlyCycle = false;
  bool _isRefreshing = false;

  WorkspaceQuotaModel _quota = const WorkspaceQuotaModel(
    aiMessagesUsed: 20,
    aiMessagesCap: 50000,
    teamSeatsUsed: 1,
    teamSeatsCap: 15,
    catalogProductsUsed: 1,
    isCatalogUnlimited: true,
    knowledgeSourcesUsed: 0,
    knowledgeSourcesCap: 200,
  );

  final List<PricingPlanModel> _availablePlans = const [
    PricingPlanModel(
      id: 'starter',
      title: 'Starter Tier',
      tagline:
          'Essential AI automation for growing online shops & single retail outlets.',
      monthlyPrice: 2499,
      yearlyPricePerMonth: 2124,
      isPopular: false,
      buttonLabel: 'Upgrade to Starter Tier',
      features: [
        '4,000 AI Messages / mo',
        '2 Team Member Seat(s)',
        '150 Products in Catalog',
        'Facebook Messenger & Webchat',
        'Standard Chat Support',
      ],
    ),
    PricingPlanModel(
      id: 'growth',
      title: 'Growth Pro',
      tagline:
          'Full omnichannel AI sales & dispatch automation for high-volume retail brands.',
      monthlyPrice: 6999,
      yearlyPricePerMonth: 5949,
      isPopular: true,
      buttonLabel: 'Upgrade to Growth Pro',
      features: [
        '12,000 AI Messages / mo',
        '5 Team Member Seat(s)',
        '1500 Products in Catalog',
        'WhatsApp Business, FB & IG',
        'Priority WhatsApp Support',
      ],
    ),
    PricingPlanModel(
      id: 'enterprise',
      title: 'Enterprise Scale',
      tagline:
          'Custom omnichannel AI infrastructure, multi-warehouse dispatch & dedicated SLA.',
      monthlyPrice: 24999,
      yearlyPricePerMonth: 21249,
      isPopular: false,
      buttonLabel: 'Upgrade to Enterprise Scale',
      features: [
        '50,000 AI Messages / mo',
        '15 Team Member Seat(s)',
        'Unlimited in Catalog',
        'WhatsApp Business, FB & IG',
        '24/7 Dedicated Account Manager',
      ],
    ),
  ];

  final List<PaymentSubmissionModel> _paymentHistory = [
    const PaymentSubmissionModel(
      id: 'sub-1',
      date: '27/09/2026',
      planAndCycle: 'Growth (Monthly)',
      method: 'BKASH',
      transactionId: '33243',
      amount: 6999,
      currency: 'BDT',
      status: PaymentStatus.pendingVerification,
    ),
  ];

  // Getters
  String get currentPlanName => _currentPlanName;
  int get currentPlanPrice => _currentPlanPrice;
  String get currentPlanDescription => _currentPlanDescription;
  String get currentPlanStatus => _currentPlanStatus;
  bool get isYearlyCycle => _isYearlyCycle;
  bool get isRefreshing => _isRefreshing;
  WorkspaceQuotaModel get quota => _quota;
  List<PricingPlanModel> get availablePlans => _availablePlans;
  List<PaymentSubmissionModel> get paymentHistory =>
      List.unmodifiable(_paymentHistory);

  void toggleBillingCycle(bool isYearly) {
    if (_isYearlyCycle != isYearly) {
      _isYearlyCycle = isYearly;
      notifyListeners();
    }
  }

  Future<void> refreshStatus() async {
    _isRefreshing = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 650));
    _isRefreshing = false;
    notifyListeners();
  }

  void reactivateWorkspace() {
    _currentPlanStatus = 'ACTIVE';
    notifyListeners();
  }

  void submitPayment({
    required String planTitle,
    required String method,
    required String transactionId,
    required int amount,
  }) {
    final cycle = _isYearlyCycle ? 'Yearly' : 'Monthly';
    final newEntry = PaymentSubmissionModel(
      id: 'sub-${DateTime.now().millisecondsSinceEpoch}',
      date: _formatCurrentDate(),
      planAndCycle: '$planTitle ($cycle)',
      method: method.toUpperCase(),
      transactionId: transactionId.trim(),
      amount: amount,
      currency: 'BDT',
      status: PaymentStatus.pendingVerification,
    );

    _paymentHistory.insert(0, newEntry);
    notifyListeners();
  }

  String _formatCurrentDate() {
    final now = DateTime.now();
    final d = now.day.toString().padLeft(2, '0');
    final m = now.month.toString().padLeft(2, '0');
    final y = now.year.toString();
    return '$d/$m/$y';
  }
}
