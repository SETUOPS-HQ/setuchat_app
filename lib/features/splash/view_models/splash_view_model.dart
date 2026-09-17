import 'dart:developer';
import '../../../core/base/base_view_model.dart';
import '../../auth/sign_in/repositories/auth_repository.dart';

class SplashViewModel extends BaseViewModel {
  final AuthRepository _authRepository;
  bool _isReady = false;

  SplashViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository;

  bool get isReady => _isReady;
  bool get isAuthenticated => _authRepository.isLoggedIn();

  Future<void> init({
    Duration minDisplayDuration = const Duration(milliseconds: 1500),
  }) async {
    setBusy(true);
    try {
      final tasks = <Future<dynamic>>[
        _authRepository.initializeAppSession(),
      ];
      if (minDisplayDuration > Duration.zero) {
        tasks.add(Future.delayed(minDisplayDuration));
      }
      await Future.wait(tasks);

      if (_authRepository.isLoggedIn()) {
        final token = _authRepository.getAccessToken();
        if (token != null && token.isNotEmpty) {
          log("Token verified on startup: $token");
        }
      }
    } catch (e) {
      log("Error during SplashViewModel initialization: $e");
      setError(e.toString());
    } finally {
      _isReady = true;
      setBusy(false);
    }
  }
}
