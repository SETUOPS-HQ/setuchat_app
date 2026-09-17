import '../../../../core/network/api_client.dart';
import '../../../../networks/endpoints.dart';
import '../models/auth_response_model.dart';
import '../models/login_request.dart';

abstract class AuthRemoteDataSource {
  void updateAuthToken(String token);
  Future<AuthResponseModel> login(LoginRequest request);
  Future<dynamic> register(Map<String, dynamic> data);
  Future<dynamic> verifyOtp(Map<String, dynamic> data);
  Future<dynamic> logout();
  Future<dynamic> forgotPassword(String email);
  Future<dynamic> resetPassword(Map<String, dynamic> data);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  void updateAuthToken(String token) {
    _apiClient.updateAuthToken(token);
  }

  @override
  Future<AuthResponseModel> login(LoginRequest request) async {
    final response = await _apiClient.post(
      EndPoints.login(),
      data: request.toJson(),
    );
    return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<dynamic> register(Map<String, dynamic> data) async {
    final response = await _apiClient.post(EndPoints.signup(), data: data);
    return response.data;
  }

  @override
  Future<dynamic> verifyOtp(Map<String, dynamic> data) async {
    final response = await _apiClient.post(EndPoints.verifyOtp(), data: data);
    return response.data;
  }

  @override
  Future<dynamic> logout() async {
    final response = await _apiClient.post(EndPoints.logout());
    return response.data;
  }

  @override
  Future<dynamic> forgotPassword(String email) async {
    final response = await _apiClient.post(
      EndPoints.forgetPassword(),
      data: {'email': email},
    );
    return response.data;
  }

  @override
  Future<dynamic> resetPassword(Map<String, dynamic> data) async {
    final response = await _apiClient.post(
      EndPoints.resetPassword(),
      data: data,
    );
    return response.data;
  }
}
