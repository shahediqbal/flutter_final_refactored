abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException(super.message, {String? code})
      : super(code: code ?? 'NETWORK_ERROR');
}

class ServerException extends AppException {
  final int? statusCode;

  ServerException(
    super.message, {
    this.statusCode,
    String? code,
  }) : super(code: code ?? 'SERVER_ERROR');
}

class AuthException extends AppException {
  AuthException(super.message, {String? code})
      : super(code: code ?? 'AUTH_ERROR');
}

class ValidationException extends AppException {
  final String? field;

  ValidationException(
    super.message, {
    this.field,
    String? code,
  }) : super(code: code ?? 'VALIDATION_ERROR');
}

class TimeoutException extends AppException {
  TimeoutException(super.message, {String? code})
      : super(code: code ?? 'TIMEOUT_ERROR');
}

class LocationException extends AppException {
  LocationException(super.message, {String? code})
      : super(code: code ?? 'LOCATION_ERROR');
}

class CacheException extends AppException {
  CacheException(super.message, {String? code})
      : super(code: code ?? 'CACHE_ERROR');
}

class UnknownException extends AppException {
  UnknownException(super.message, {String? code})
      : super(code: code ?? 'UNKNOWN_ERROR');
}
