import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/location.dart';

part 'location_model.freezed.dart';
part 'location_model.g.dart';

@freezed
class LocationModel with _$LocationModel {
  const factory LocationModel({
    required String id,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    required String? phoneNumber,
    required String? contactPerson,
    required DateTime createdAt,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  factory LocationModel.fromEntity(Location location) {
    return LocationModel(
      id: location.id,
      name: location.name,
      address: location.address,
      latitude: location.latitude,
      longitude: location.longitude,
      phoneNumber: location.phoneNumber,
      contactPerson: location.contactPerson,
      createdAt: location.createdAt,
    );
  }

  // TODO: toEntity() - convert model to entity
  // Location toEntity() => Location(...);
}
