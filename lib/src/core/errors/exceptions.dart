abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException(String message, {String? code})
      : super(message, code: code ?? 'NETWORK_ERROR');
}

class ServerException extends AppException {
  final int? statusCode;

  ServerException(
    String message, {
    this.statusCode,
    String? code,
  }) : super(message, code: code ?? 'SERVER_ERROR');
}

class AuthException extends AppException {
  AuthException(String message, {String? code})
      : super(message, code: code ?? 'AUTH_ERROR');
}

class ValidationException extends AppException {
  final String? field;

  ValidationException(
    String message, {
    this.field,
    String? code,
  }) : super(message, code: code ?? 'VALIDATION_ERROR');
}

class TimeoutException extends AppException {
  TimeoutException(String message, {String? code})
      : super(message, code: code ?? 'TIMEOUT_ERROR');
}

class LocationException extends AppException {
  LocationException(String message, {String? code})
      : super(message, code: code ?? 'LOCATION_ERROR');
}

class CacheException extends AppException {
  CacheException(String message, {String? code})
      : super(message, code: code ?? 'CACHE_ERROR');
}

class UnknownException extends AppException {
  UnknownException(String message, {String? code})
      : super(message, code: code ?? 'UNKNOWN_ERROR');
}
