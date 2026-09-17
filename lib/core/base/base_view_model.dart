import 'package:flutter/foundation.dart';

enum ViewState { idle, busy, error, success }

abstract class BaseViewModel extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  String? _errorMessage;
  bool _disposed = false;

  ViewState get state => _state;
  bool get isBusy => _state == ViewState.busy;
  bool get hasError => _errorMessage != null && _errorMessage!.isNotEmpty;
  String? get errorMessage => _errorMessage;
  bool get isDisposed => _disposed;

  void setState(ViewState viewState) {
    if (_disposed) return;
    _state = viewState;
    notifyListeners();
  }

  void setBusy(bool value) {
    if (_disposed) return;
    _state = value ? ViewState.busy : ViewState.idle;
    if (value) {
      _errorMessage = null;
    }
    notifyListeners();
  }

  void setError(String? message) {
    if (_disposed) return;
    _errorMessage = message;
    _state = ViewState.error;
    notifyListeners();
  }

  void setSuccess() {
    if (_disposed) return;
    _errorMessage = null;
    _state = ViewState.success;
    notifyListeners();
  }

  void setIdle() {
    if (_disposed) return;
    _errorMessage = null;
    _state = ViewState.idle;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
