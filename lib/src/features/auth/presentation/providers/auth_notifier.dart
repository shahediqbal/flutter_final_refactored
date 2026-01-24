import 'package:riverpod/riverpod.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';
import 'auth_state.dart';
import 'auth_providers.dart';

/// Authentication state notifier provider
class AuthNotifier extends StateNotifier<AuthState> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AuthState.idle());

  /// Login with phone and password
  Future<void> login({required String phone, required String password}) async {
    state = const AuthState.loading();

    final loginUseCase = _ref.read(loginUseCaseProvider);
    final result = await loginUseCase.call(phone: phone, password: password);

    result.fold(
      (failure) => state = AuthState.error(failure),
      (authResponse) {
        state = AuthState.authenticated(authResponse);
      },
    );
  }

  /// Get OTP for phone number
  Future<void> getOtp({required String phone}) async {
    state = const AuthState.loading();

    final getOtpUseCase = _ref.read(getOtpUseCaseProvider);
    final result = await getOtpUseCase.call(phone: phone);

    result.fold(
      (failure) => state = AuthState.error(failure),
      (_) {
        state = AuthState.otpSent(phone);
      },
    );
  }

  /// Verify OTP
  Future<void> verifyOtp({required String phone, required String otp}) async {
    state = const AuthState.loading();

    final verifyOtpUseCase = _ref.read(verifyOtpUseCaseProvider);
    final result = await verifyOtpUseCase.call(phone: phone, otp: otp);

    result.fold(
      (failure) => state = AuthState.error(failure),
      (authResponse) {
        state = AuthState.authenticated(authResponse);
      },
    );
  }

  /// Update user profile
  Future<void> updateProfile({
    required String name,
    required String email,
    String? address,
    String? city,
    String? nidNumber,
  }) async {
    state = const AuthState.loading();
    final updateProfileUseCase = _ref.read(updateProfileUseCaseProvider);
    final result = await updateProfileUseCase.call(
      name: name,
      email: email,
      address: address,
      city: city,
      nidNumber: nidNumber,
    );

    result.fold(
      (failure) => state = AuthState.error(failure),
      (_) {
        // Update profile success - go back to idle state
        state = const AuthState.idle();
      },
    );
  }

  /// Logout
  Future<void> logout() async {
    state = const AuthState.loading();
    final logoutUseCase = _ref.read(logoutUseCaseProvider);
    final result = await logoutUseCase.call();

    result.fold(
      (failure) => state = AuthState.error(failure),
      (_) {
        state = const AuthState.unauthenticated();
      },
    );
  }

  /// Reset to idle state
  void reset() {
    state = const AuthState.idle();
  }
}

/// Riverpod provider for auth state
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});
