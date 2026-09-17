import '../data/auth_local_data_source.dart';
import '../data/auth_remote_data_source.dart';
import '../models/login_request.dart';
import '../models/user_model.dart';

abstract class AuthRepository {
  Future<void> initializeAppSession();
  bool isLoggedIn();
  String? getAccessToken();
  String? getUserId();
  Future<UserModel?> login(String email, String password);
  Future<void> logout();
  Future<dynamic> register(Map<String, dynamic> data);
  Future<dynamic> verifyOtp(Map<String, dynamic> data);
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  @override
  Future<void> initializeAppSession() async {
    await _localDataSource.initializeDeviceAndSession();
    final token = _localDataSource.getAccessToken();
    if (token != null && token.isNotEmpty) {
      _remoteDataSource.updateAuthToken(token);
    }
  }

  @override
  bool isLoggedIn() {
    return _localDataSource.isLoggedIn();
  }

  @override
  String? getAccessToken() {
    return _localDataSource.getAccessToken();
  }

  @override
  String? getUserId() {
    return _localDataSource.getUserId();
  }

  @override
  Future<UserModel?> login(String email, String password) async {
    final response = await _remoteDataSource.login(
      LoginRequest(email: email, password: password),
    );

    if (response.token.isNotEmpty) {
      await _localDataSource.saveSession(
        token: response.token,
        userId: response.user?.id,
        role: response.user?.role,
      );
      _remoteDataSource.updateAuthToken(response.token);
    }
    return response.user;
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (_) {
      // Ignore network errors on logout to ensure local session is cleared
    } finally {
      await _localDataSource.clearSession();
    }
  }

  @override
  Future<dynamic> register(Map<String, dynamic> data) {
    return _remoteDataSource.register(data);
  }

  @override
  Future<dynamic> verifyOtp(Map<String, dynamic> data) {
    return _remoteDataSource.verifyOtp(data);
  }
}
