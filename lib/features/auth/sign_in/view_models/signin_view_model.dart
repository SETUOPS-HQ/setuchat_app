import 'package:flutter/material.dart';
import '../../../../constants/app_constants.dart';
import '../../../../core/base/base_view_model.dart';

class SigninViewModel extends BaseViewModel {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isRememberMe = true;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get isRememberMe => _isRememberMe;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleRememberMe() {
    _isRememberMe = !_isRememberMe;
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

  Future<bool> signIn() async {
    // Static flow without API call
    return true;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
