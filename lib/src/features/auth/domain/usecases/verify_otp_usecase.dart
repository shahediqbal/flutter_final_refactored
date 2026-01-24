import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/utils/input_validator.dart';
import '../entities/auth_response.dart';
import '../repositories/auth_repository.dart';

/// Verify OTP use case
class VerifyOtpUseCase {
  final AuthRepository repository;

  VerifyOtpUseCase(this.repository);

  Future<Result<AuthResponse>> call({
    required String phone,
    required String otp,
  }) async {
    // Validate phone
    final phoneError = InputValidator.validatePhoneNumber(phone);
    if (phoneError != null) {
      return Result.failure(Failure.validation(message: phoneError));
    }

    // Validate OTP
    final otpError = InputValidator.validateOTP(otp);
    if (otpError != null) {
      return Result.failure(Failure.validation(message: otpError));
    }

    // Call repository
    return repository.verifyOtp(phone: phone, otp: otp);
  }
}
