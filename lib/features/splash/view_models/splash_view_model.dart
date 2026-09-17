import '../../../core/base/base_view_model.dart';

class SplashViewModel extends BaseViewModel {
  bool _isReady = false;

  bool get isReady => _isReady;
  bool get isAuthenticated => false;

  Future<void> init({
    Duration minDisplayDuration = const Duration(milliseconds: 2200),
  }) async {
    setBusy(true);
    try {
      if (minDisplayDuration > Duration.zero) {
        await Future.delayed(minDisplayDuration);
      }
    } finally {
      _isReady = true;
      setBusy(false);
    }
  }
}
