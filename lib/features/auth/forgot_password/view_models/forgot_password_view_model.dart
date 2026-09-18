import 'package:flutter/material.dart';
import '../../../../constants/app_constants.dart';
import '../../../../core/base/base_view_model.dart';

class ForgotPasswordViewModel extends BaseViewModel {
  final TextEditingController emailController = TextEditingController();

  bool isValidEmail(String? email) {
    if (email == null || email.trim().isEmpty) return false;
    return RegExp(AppRegExpText.kRegExpEmail).hasMatch(email.trim());
  }

  Future<bool> sendResetCode() async {
    // Pure static flow - no API calls
    return true;
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
