import 'package:freezed_annotation/freezed_annotation.dart';
import 'failures.dart';

part 'result.freezed.dart';

/// Result class for handling success and failure cases
@freezed
class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(Failure failure) = _Failure<T>;
}

/// Extension for Result with utility methods
extension ResultExt<T> on Result<T> {
  /// Map over success value
  Result<U> map<U>(U Function(T) mapper) => when(
        success: (data) => Result.success(mapper(data)),
        failure: (failure) => Result.failure(failure),
      );

  /// Flat map over success value
  Result<U> flatMap<U>(Result<U> Function(T) mapper) => when(
        success: (data) => mapper(data),
        failure: (failure) => Result.failure(failure),
      );

  /// Fold the result into a single value
  U fold<U>(
    U Function(Failure) onFailure,
    U Function(T) onSuccess,
  ) =>
      when(
        success: onSuccess,
        failure: onFailure,
      );

  /// Get success value or null
  T? getOrNull() => when(
        success: (data) => data,
        failure: (_) => null,
      );

  /// Get failure or null
  Failure? getFailureOrNull() => when(
        success: (_) => null,
        failure: (failure) => failure,
      );

  /// Check if result is success
  bool get isSuccess => this is Success<T>;

  /// Check if result is failure
  bool get isFailure => this is! Success<T>;
}
