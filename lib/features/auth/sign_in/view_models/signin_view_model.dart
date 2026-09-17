import 'package:flutter/material.dart';
import '../../../../constants/app_constants.dart';
import '../../../../core/base/base_view_model.dart';
import '../repositories/auth_repository.dart';

class SigninViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isTermsAccepted = true;

  SigninViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get isTermsAccepted => _isTermsAccepted;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleTerms() {
    _isTermsAccepted = !_isTermsAccepted;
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

  bool get canSubmit =>
      isValidEmail(emailController.text) &&
      isValidPassword(passwordController.text) &&
      _isTermsAccepted;

  Future<bool> signIn() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (!isValidEmail(email)) {
      setError('Please enter a valid email address');
      return false;
    }

    if (!isValidPassword(password)) {
      setError('Password must be at least 6 characters');
      return false;
    }

    setBusy(true);
    try {
      final user = await _authRepository.login(email, password);
      setSuccess();
      return user != null || _authRepository.isLoggedIn();
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setBusy(false);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
