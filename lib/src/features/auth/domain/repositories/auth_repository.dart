import 'package:TradeZentrum/src/core/errors/result.dart';
import '../entities/auth_response.dart';

/// Abstract repository for authentication operations
abstract class AuthRepository {
  /// Login with phone and password
  /// Returns Result<AuthResponse> containing token and user data
  Future<Result<AuthResponse>> login({
    required String phone,
    required String password,
  });

  /// Verify OTP for phone verification
  /// Returns Result<AuthResponse> on success
  Future<Result<AuthResponse>> verifyOtp({
    required String phone,
    required String otp,
  });

  /// Get OTP for phone number
  /// Returns Result<void> on success
  Future<Result<void>> getOtp({required String phone});

  /// Update user profile information
  /// Returns Result<void> on success
  Future<Result<void>> updateProfile({
    required String name,
    required String email,
    required String? address,
    required String? city,
    required String? nidNumber,
  });

  /// Logout and clear credentials
  /// Returns Result<void> on success
  Future<Result<void>> logout();

  /// Refresh access token using refresh token
  /// Returns Result<AuthResponse> with new token
  Future<Result<AuthResponse>> refreshToken();

  /// Get current user (from storage if logged in)
  /// Returns Result<AuthResponse> if user exists
  Future<Result<AuthResponse>> getCurrentUser();
}
