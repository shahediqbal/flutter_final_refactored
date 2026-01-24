import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.g.dart';

/// User model with JSON serialization
@JsonSerializable()
class UserModel {
  final String id;
  final String phone;
  final String name;
  final String email;
  @JsonKey(name: 'profile_image')
  final String? profileImage;
  final String? address;
  final String? city;
  final String? state;
  @JsonKey(name: 'zip_code')
  final String? zipCode;
  final double? latitude;
  final double? longitude;
  @JsonKey(name: 'nid_number')
  final String? nidNumber;
  @JsonKey(name: 'company_name')
  final String? companyName;
  @JsonKey(name: 'bin_number')
  final String? binNumber;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.phone,
    required this.name,
    required this.email,
    this.profileImage,
    this.address,
    this.city,
    this.state,
    this.zipCode,
    this.latitude,
    this.longitude,
    this.nidNumber,
    this.companyName,
    this.binNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

/// Extension for converting UserModel to User entity
extension UserModelX on UserModel {
  User toEntity() => User(
        id: id,
        phone: phone,
        name: name,
        email: email,
        profileImage: profileImage,
        address: address,
        city: city,
        state: state,
        zipCode: zipCode,
        latitude: latitude,
        longitude: longitude,
        nidNumber: nidNumber,
        companyName: companyName,
        binNumber: binNumber,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );

  /// Create UserModel from User entity
  static UserModel fromEntity(User user) => UserModel(
        id: user.id,
        phone: user.phone,
        name: user.name,
        email: user.email,
        profileImage: user.profileImage,
        address: user.address,
        city: user.city,
        state: user.state,
        zipCode: user.zipCode,
        latitude: user.latitude,
        longitude: user.longitude,
        nidNumber: user.nidNumber,
        companyName: user.companyName,
        binNumber: user.binNumber,
        createdAt: user.createdAt,
        updatedAt: user.updatedAt,
      );
}
