import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/core/base/base_view_model.dart';
import 'package:setuchat/features/auth/sign_in/models/login_request.dart';
import 'package:setuchat/features/auth/sign_in/models/user_model.dart';
import 'package:setuchat/features/auth/sign_in/repositories/auth_repository.dart';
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

class _FakeAuthRepository implements AuthRepository {
  bool _isLoggedIn = false;
  String? _token;

  _FakeAuthRepository({bool loggedIn = false, String? token})
    : _isLoggedIn = loggedIn,
      _token = token;

  @override
  Future<void> initializeAppSession() async {}

  @override
  bool isLoggedIn() => _isLoggedIn;

  @override
  String? getAccessToken() => _token;

  @override
  String? getUserId() => 'user-123';

  @override
  Future<UserModel?> login(String email, String password) async {
    _isLoggedIn = true;
    _token = 'fake-jwt-token';
    return UserModel(id: 'user-123', name: 'Test User', email: email);
  }

  @override
  Future<void> logout() async {
    _isLoggedIn = false;
    _token = null;
  }

  @override
  Future register(Map<String, dynamic> data) async => null;

  @override
  Future verifyOtp(Map<String, dynamic> data) async => null;
}

void main() {
  group('MVVM Core & Models Test', () {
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

    test('SplashViewModel initialization and authentication check', () async {
      final repo = _FakeAuthRepository(loggedIn: true, token: 'secret-token');
      final vm = SplashViewModel(authRepository: repo);

      expect(vm.isReady, false);
      await vm.init();

      expect(vm.isReady, true);
      expect(vm.isAuthenticated, true);
      expect(vm.hasError, false);
    });

    test('SplashViewModel unauthenticated check', () async {
      final repo = _FakeAuthRepository(loggedIn: false);
      final vm = SplashViewModel(authRepository: repo);

      await vm.init();

      expect(vm.isReady, true);
      expect(vm.isAuthenticated, false);
    });
  });
}
