import 'user_model.dart';

class AuthResponseModel {
  final String token;
  final UserModel? user;
  final String? message;
  final bool success;

  const AuthResponseModel({
    required this.token,
    this.user,
    this.message,
    this.success = true,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic> ? json['data'] as Map<String, dynamic> : json;
    final tokenStr = (data['token'] ?? data['access_token'] ?? json['token'] ?? json['access_token'] ?? '').toString();

    UserModel? userObj;
    if (data['user'] is Map<String, dynamic>) {
      userObj = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } else if (json['user'] is Map<String, dynamic>) {
      userObj = UserModel.fromJson(json['user'] as Map<String, dynamic>);
    }

    return AuthResponseModel(
      token: tokenStr,
      user: userObj,
      message: json['message'] as String?,
      success: json['success'] as bool? ?? true,
    );
  }
}
