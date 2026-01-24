import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Base failure class for handling errors across the app
@freezed
class Failure with _$Failure {
  const factory Failure.network({
    required String message,
    String? code,
  }) = NetworkFailure;

  const factory Failure.server({
    required String message,
    int? statusCode,
    String? code,
  }) = ServerFailure;

  const factory Failure.auth({
    required String message,
    String? code,
  }) = AuthFailure;

  const factory Failure.validation({
    required String message,
    String? field,
  }) = ValidationFailure;

  const factory Failure.timeout({
    required String message,
  }) = TimeoutFailure;

  const factory Failure.locationPermission({
    required String message,
  }) = LocationPermissionFailure;

  const factory Failure.unknown({
    required String message,
  }) = UnknownFailure;
}

/// Extension to get message from failure
extension FailureExtension on Failure {
  String get message => when(
        network: (msg, _) => msg,
        server: (msg, _, __) => msg,
        auth: (msg, _) => msg,
        validation: (msg, _) => msg,
        timeout: (msg) => msg,
        locationPermission: (msg) => msg,
        unknown: (msg) => msg,
      );
}
