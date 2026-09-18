import 'package:flutter/material.dart';
import '../../../../core/base/base_view_model.dart';

class CreateNewPasswordViewModel extends BaseViewModel {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  bool get isNewPasswordVisible => _isNewPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  void toggleNewPasswordVisibility() {
    _isNewPasswordVisible = !_isNewPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  bool isValidPassword(String? password) {
    if (password == null) return false;
    return password.length >= 6;
  }

  bool isPasswordsMatching() {
    return newPasswordController.text.isNotEmpty &&
        newPasswordController.text == confirmPasswordController.text;
  }

  Future<bool> setNewPassword() async {
    // Pure static flow - no API calls
    return true;
  }

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
