/// Global app configuration
class AppConfig {
  // Network timeouts
  static const int connectionTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds
  static const int sendTimeout = 30; // seconds

  // Retry configuration
  static const int maxRetries = 3;
  static const int retryDelayMs = 1000;

  // OTP configuration
  static const int otpExpirationSeconds = 120;
  static const int otpResendDelaySeconds = 60;

  // Location configuration
  static const int locationTimeoutSeconds = 30;

  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userProfileKey = 'user_profile';
  static const String rememberMeKey = 'remember_me';
  static const String emailKey = 'user_email';

  // App version
  static const String appVersion = '1.0.1';
  static const String appBuildNumber = '5';
}
