import 'package:freezed_annotation/freezed_annotation.dart';

part 'transportation.freezed.dart';

/// Transportation status enum
enum TransportationStatus {
  @JsonValue('available')
  available,
  @JsonValue('in_use')
  inUse,
  @JsonValue('maintenance')
  maintenance,
  @JsonValue('inactive')
  inactive,
}

/// Transportation/Vehicle entity
@freezed
class Transportation with _$Transportation {
  const factory Transportation({
    required String id,
    required String name,
    required String registrationNumber,
    required String vehicleType,
    required TransportationStatus status,
    required String? driverId,
    required String? driverName,
    required double? currentLatitude,
    required double? currentLongitude,
    required int capacity,
    required DateTime createdAt,
    required DateTime? lastLocationUpdate,
  }) = _Transportation;
}
