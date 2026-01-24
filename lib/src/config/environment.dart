/// Environment configuration for the app
enum Environment {
  dev,
  production,
}

class EnvironmentConfig {
  static const Environment currentEnvironment = Environment.dev;

  static String get baseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return 'https://octopi.algologix.com.bd/api/';
      case Environment.production:
        return 'https://api.tradezentrum.com/api/';
    }
  }

  static bool get isDev => currentEnvironment == Environment.dev;
  static bool get isProduction => currentEnvironment == Environment.production;

  static String get appName {
    switch (currentEnvironment) {
      case Environment.dev:
        return 'Trade Zentrum (DEV)';
      case Environment.production:
        return 'Trade Zentrum';
    }
  }
}
