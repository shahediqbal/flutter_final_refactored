import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/utils/input_validator.dart';
import '../repositories/auth_repository.dart';

/// Get OTP use case
class GetOtpUseCase {
  final AuthRepository repository;

  GetOtpUseCase(this.repository);

  Future<Result<void>> call({required String phone}) async {
    // Validate phone
    final phoneError = InputValidator.validatePhoneNumber(phone);
    if (phoneError != null) {
      return Result.failure(Failure.validation(message: phoneError));
    }

    // Call repository
    return repository.getOtp(phone: phone);
  }
}
