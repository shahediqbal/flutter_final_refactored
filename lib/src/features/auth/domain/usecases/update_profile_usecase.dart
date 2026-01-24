import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/utils/input_validator.dart';
import '../repositories/auth_repository.dart';

/// Update profile use case
class UpdateProfileUseCase {
  final AuthRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<Result<void>> call({
    required String name,
    required String email,
    String? address,
    String? city,
    String? nidNumber,
  }) async {
    // Validate name
    final nameError = InputValidator.validateRequired(name);
    if (nameError != null) {
      return Result.failure(Failure.validation(message: nameError));
    }

    // Validate email
    final emailError = InputValidator.validateEmail(email);
    if (emailError != null) {
      return Result.failure(Failure.validation(message: emailError));
    }

    // Call repository
    return repository.updateProfile(
      name: name,
      email: email,
      address: address,
      city: city,
      nidNumber: nidNumber,
    );
  }
}
