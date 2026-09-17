import 'package:flutter/material.dart';
import '../../../../constants/app_constants.dart';
import '../../../../core/base/base_view_model.dart';

class SignupViewModel extends BaseViewModel {
  final TextEditingController companyController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isTermsAgreed = true;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get isTermsAgreed => _isTermsAgreed;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleTerms() {
    _isTermsAgreed = !_isTermsAgreed;
    notifyListeners();
  }

  bool isValidEmail(String? email) {
    if (email == null || email.trim().isEmpty) return false;
    return RegExp(AppRegExpText.kRegExpEmail).hasMatch(email.trim());
  }

  bool isValidPassword(String? password) {
    if (password == null) return false;
    return password.length >= 6;
  }

  Future<bool> signUp() async {
    // Pure static flow - no API calls
    return true;
  }

  @override
  void dispose() {
    companyController.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
