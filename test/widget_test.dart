import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/core/base/base_view_model.dart';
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

      vm.toggleTerms();
      expect(vm.isTermsAgreed, false);

      vm.togglePasswordVisibility();
      expect(vm.isPasswordVisible, true);

      final result = await vm.signUp();
      expect(result, true);
    });
  });
}
