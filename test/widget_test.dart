import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/core/base/base_view_model.dart';
import 'package:setuchat/features/auth/create_new_password/view_models/create_new_password_view_model.dart';
import 'package:setuchat/features/auth/forgot_password/view_models/forgot_password_view_model.dart';
import 'package:setuchat/features/auth/otp/view_models/otp_view_model.dart';
import 'package:setuchat/features/auth/password_updated/view_models/password_updated_view_model.dart';
import 'package:setuchat/features/auth/sign_in/models/login_request.dart';
import 'package:setuchat/features/auth/sign_in/models/user_model.dart';
import 'package:setuchat/features/auth/sign_in/view_models/signin_view_model.dart';
import 'package:setuchat/features/auth/sign_up/view_models/signup_view_model.dart';
import 'package:setuchat/features/splash/view_models/splash_view_model.dart';

class TestViewModel extends BaseViewModel {
  void doWork() {
    setBusy(true);
  }

  void failWork() {
    setError('Failed');
  }

  void completeWork() {
    setSuccess();
  }
}

void main() {
  group('MVVM Core & Static Models Test', () {
    test('BaseViewModel state transitions', () {
      final vm = TestViewModel();
      expect(vm.state, ViewState.idle);
      expect(vm.isBusy, false);
      expect(vm.hasError, false);

      vm.doWork();
      expect(vm.state, ViewState.busy);
      expect(vm.isBusy, true);

      vm.failWork();
      expect(vm.state, ViewState.error);
      expect(vm.errorMessage, 'Failed');
      expect(vm.hasError, true);

      vm.completeWork();
      expect(vm.state, ViewState.success);
      expect(vm.hasError, false);
      expect(vm.errorMessage, null);
    });

    test('UserModel JSON serialization', () {
      final json = {
        'id': '123',
        'name': 'Test User',
        'email': 'test@example.com',
        'role': 'admin',
      };

      final user = UserModel.fromJson(json);
      expect(user.id, '123');
      expect(user.name, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.role, 'admin');

      final serialized = user.toJson();
      expect(serialized['id'], '123');
      expect(serialized['name'], 'Test User');
    });

    test('LoginRequest JSON serialization', () {
      final request = LoginRequest(
        email: 'dev@example.com',
        password: 'password123',
      );

      final json = request.toJson();
      expect(json['email'], 'dev@example.com');
      expect(json['password'], 'password123');
    });

    test('SplashViewModel static flow', () async {
      final vm = SplashViewModel();

      expect(vm.isReady, false);
      expect(vm.isAuthenticated, false);
      await vm.init(minDisplayDuration: Duration.zero);

      expect(vm.isReady, true);
      expect(vm.isAuthenticated, false);
      expect(vm.hasError, false);
    });

    test('SigninViewModel static sign in', () async {
      final vm = SigninViewModel();

      expect(vm.isRememberMe, true);
      expect(vm.isPasswordVisible, false);

      vm.toggleRememberMe();
      expect(vm.isRememberMe, false);

      vm.togglePasswordVisibility();
      expect(vm.isPasswordVisible, true);

      final result = await vm.signIn();
      expect(result, true);
    });

    test('SignupViewModel static sign up', () async {
      final vm = SignupViewModel();

      expect(vm.isTermsAgreed, true);
      expect(vm.isPasswordVisible, false);
      expect(vm.isConfirmPasswordVisible, false);

      vm.toggleTerms();
      expect(vm.isTermsAgreed, false);

      vm.togglePasswordVisibility();
      expect(vm.isPasswordVisible, true);

      vm.toggleConfirmPasswordVisibility();
      expect(vm.isConfirmPasswordVisible, true);

      final result = await vm.signUp();
      expect(result, true);
    });

    test('ForgotPasswordViewModel static flow', () async {
      final vm = ForgotPasswordViewModel();
      expect(vm.isBusy, false);
      expect(vm.isValidEmail('test@company.com'), true);
      expect(vm.isValidEmail(''), false);

      final result = await vm.sendResetCode();
      expect(result, true);
    });

    test('OtpViewModel static flow', () async {
      final vm = OtpViewModel();
      expect(vm.isBusy, false);
      expect(vm.isCompleted, false);

      vm.onOtpChanged('12345');
      expect(vm.isCompleted, false);

      vm.onOtpChanged('123456');
      expect(vm.isCompleted, true);

      final result = await vm.verifyOtp();
      expect(result, true);
    });

    test('CreateNewPasswordViewModel static flow', () async {
      final vm = CreateNewPasswordViewModel();
      expect(vm.isBusy, false);
      expect(vm.isNewPasswordVisible, false);
      expect(vm.isConfirmPasswordVisible, false);

      vm.toggleNewPasswordVisibility();
      expect(vm.isNewPasswordVisible, true);

      vm.toggleConfirmPasswordVisibility();
      expect(vm.isConfirmPasswordVisible, true);

      expect(vm.isValidPassword('123456'), true);
      expect(vm.isValidPassword('123'), false);

      final result = await vm.setNewPassword();
      expect(result, true);
    });

    test('PasswordUpdatedViewModel static flow', () {
      final vm = PasswordUpdatedViewModel();
      expect(vm.isBusy, false);
      expect(vm.hasError, false);
    });

    testWidgets('reset_pass.svg renders without throwing', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SvgPicture.asset('assets/icons/reset_pass.svg'),
          ),
        ),
      );
      expect(find.byType(SvgPicture), findsOneWidget);
    });
  });
}
