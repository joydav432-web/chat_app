// ─────────────────────────────────────────────
//  utils/api_urls.dart
// ─────────────────────────────────────────────

class ApiUrls {
  static const String baseUrl = 'https://mohosin5003.binarybards.online';

  // Auth
  static const String signUp         = '$baseUrl/api/v1/auth/signup';
  static const String login          = '$baseUrl/api/v1/auth/login';
  static const String verifyOtp      = '$baseUrl/api/v1/auth/verify-account';
  static const String resendOtp      = '$baseUrl/api/v1/auth/resend-otp';
  static const String forgotPassword = '$baseUrl/api/v1/auth/forgot-password';
  static const String resetPassword  = '$baseUrl/api/v1/auth/reset-password';
  static const String logout         = '$baseUrl/api/v1/auth/logout';
}
