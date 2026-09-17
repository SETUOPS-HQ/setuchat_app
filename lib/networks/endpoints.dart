// ignore_for_file: constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");
// const String url = "http://192.168.40.77:8000";
// const String url = "https://henock.softvencefsd.xyz";
// const String url = "https://puppy.softvencefsd.xyz/api";
const String url = "https://ericyeung123.thewarriors.team/";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class EndPoints {
  EndPoints._();
  static String signup() => "api/register";
  static String verifyOtp() => "api/verify-otp";
  static String login() => "api/login";
  static String logout() => "api/logout";
  static String forgetPassword() => "api/forget-password";
  static String otpToken() => "api/otp-token";
  static String resetPassword() => "api/reset-password";

  //refresh token
  static String refreshToken() => "api/refresh-token";

  //resend forgot otp
  static String resendForgotOtp() => "api/resend-forgot-otp";

  //resend signup otp
  static String resendSignupOtp() => "api/resend-otp";
}
