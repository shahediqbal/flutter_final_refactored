import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'auth_response.freezed.dart';

/// Authentication response containing user and token
@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required String accessToken,
    required String? refreshToken,
    required int expiresIn,
    required User user,
  }) = _AuthResponse;
}
