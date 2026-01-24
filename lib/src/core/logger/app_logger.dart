import 'package:flutter/foundation.dart';

enum LogLevel {
  debug,
  info,
  warning,
  error,
}

/// Application logger
class AppLogger {
  static const String _prefix = '[TradeZentrum]';

  static void debug(String message, {Map<String, dynamic>? extra}) {
    _log(LogLevel.debug, message, extra: extra);
  }

  static void info(String message, {Map<String, dynamic>? extra}) {
    _log(LogLevel.info, message, extra: extra);
  }

  static void warning(String message, {Map<String, dynamic>? extra}) {
    _log(LogLevel.warning, message, extra: extra);
  }

  static void error(
    String message, {
    dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) {
    _log(
      LogLevel.error,
      message,
      error: error,
      stackTrace: stackTrace,
      extra: extra,
    );
  }

  static void _log(
    LogLevel level,
    String message, {
    dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) {
    if (!kDebugMode) return;

    final timestamp = DateTime.now().toIso8601String();
    final logMessage =
        '$_prefix [$timestamp] [${level.name.toUpperCase()}] $message';

    debugPrint(logMessage);

    if (error != null) {
      debugPrint('Error: $error');
    }

    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace, label: 'StackTrace');
    }

    if (extra != null && extra.isNotEmpty) {
      debugPrint('Extra: $extra');
    }
  }
}
