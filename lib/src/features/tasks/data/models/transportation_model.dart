import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transportation.dart';

part 'transportation_model.freezed.dart';
part 'transportation_model.g.dart';

@freezed
class TransportationModel with _$TransportationModel {
  const factory TransportationModel({
    required String id,
    required String name,
    required String registrationNumber,
    required String vehicleType,
    required String status,
    required String? driverId,
    required String? driverName,
    required double? currentLatitude,
    required double? currentLongitude,
    required int capacity,
    required DateTime createdAt,
    required DateTime? lastLocationUpdate,
  }) = _TransportationModel;

  factory TransportationModel.fromJson(Map<String, dynamic> json) =>
      _$TransportationModelFromJson(json);

  factory TransportationModel.fromEntity(Transportation transportation) {
    return TransportationModel(
      id: transportation.id,
      name: transportation.name,
      registrationNumber: transportation.registrationNumber,
      vehicleType: transportation.vehicleType,
      status: transportation.status.name,
      driverId: transportation.driverId,
      driverName: transportation.driverName,
      currentLatitude: transportation.currentLatitude,
      currentLongitude: transportation.currentLongitude,
      capacity: transportation.capacity,
      createdAt: transportation.createdAt,
      lastLocationUpdate: transportation.lastLocationUpdate,
    );
  }

  // TODO: toEntity() - convert model to entity
  // Transportation toEntity() => Transportation(...);
}
