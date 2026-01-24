/// Storage key constants
class StorageKeys {
  // Auth
  static const String token = 'auth_token';
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userData = 'user_data';
  static const String userProfile = 'user_profile';
  static const String isLoggedIn = 'is_logged_in';

  // User preferences
  static const String rememberMe = 'remember_me';
  static const String userEmail = 'user_email';
  static const String userPassword = 'user_password';

  // App preferences
  static const String appTheme = 'app_theme';
  static const String appLanguage = 'app_language';
  static const String lastSync = 'last_sync';

  // Location
  static const String lastKnownLocation = 'last_known_location';
  static const String locationPermissionAsked = 'location_permission_asked';
}
