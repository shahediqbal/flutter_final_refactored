import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/utils/input_validator.dart';
import '../entities/auth_response.dart';
import '../repositories/auth_repository.dart';

/// Login use case with validation
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Result<AuthResponse>> call({
    required String phone,
    required String password,
  }) async {
    // Validate phone
    final phoneError = InputValidator.validatePhoneNumber(phone);
    if (phoneError != null) {
      return Result.failure(Failure.validation(message: phoneError));
    }

    // Validate password
    final passwordError = InputValidator.validatePassword(password);
    if (passwordError != null) {
      return Result.failure(Failure.validation(message: passwordError));
    }

    // Call repository
    return repository.login(phone: phone, password: password);
  }
}
