import 'package:flutter/material.dart';
import '../../../../core/base/base_view_model.dart';

class OtpViewModel extends BaseViewModel {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  bool _isCompleted = false;
  bool get isCompleted => _isCompleted;

  void onOtpChanged(String value) {
    _isCompleted = value.length == 6;
    notifyListeners();
  }

  Future<bool> verifyOtp() async {
    // Pure static flow - no API calls
    return true;
  }

  Future<void> resendOtp() async {
    // Pure static flow - resend OTP
  }

  @override
  void dispose() {
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }
}
