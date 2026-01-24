import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

/// User entity representing an authenticated user
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String phone,
    required String name,
    required String email,
    required String? profileImage,
    required String? address,
    required String? city,
    required String? state,
    required String? zipCode,
    required double? latitude,
    required double? longitude,
    required String? nidNumber,
    required String? companyName,
    required String? binNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _User;
}
