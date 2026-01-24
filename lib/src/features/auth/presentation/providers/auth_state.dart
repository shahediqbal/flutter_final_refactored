import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import '../../domain/entities/auth_response.dart';

part 'auth_state.freezed.dart';

/// Authentication state
@freezed
class AuthState with _$AuthState {
  /// Initial idle state
  const factory AuthState.idle() = _Idle;

  /// Loading state
  const factory AuthState.loading() = _Loading;

  /// Success state with auth response
  const factory AuthState.success(AuthResponse authResponse) = _Success;

  /// Error state with failure
  const factory AuthState.error(Failure failure) = _Error;

  /// Authenticated state
  const factory AuthState.authenticated(AuthResponse authResponse) =
      _Authenticated;

  /// Unauthenticated state
  const factory AuthState.unauthenticated() = _Unauthenticated;

  /// OTP sent state
  const factory AuthState.otpSent(String phone) = _OtpSent;

  /// OTP verified state
  const factory AuthState.otpVerified() = _OtpVerified;
}
