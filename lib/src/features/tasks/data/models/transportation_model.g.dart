// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transportation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransportationModelImpl _$$TransportationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransportationModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      registrationNumber: json['registrationNumber'] as String,
      vehicleType: json['vehicleType'] as String,
      status: json['status'] as String,
      driverId: json['driverId'] as String?,
      driverName: json['driverName'] as String?,
      currentLatitude: (json['currentLatitude'] as num?)?.toDouble(),
      currentLongitude: (json['currentLongitude'] as num?)?.toDouble(),
      capacity: (json['capacity'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLocationUpdate: json['lastLocationUpdate'] == null
          ? null
          : DateTime.parse(json['lastLocationUpdate'] as String),
    );

Map<String, dynamic> _$$TransportationModelImplToJson(
        _$TransportationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'registrationNumber': instance.registrationNumber,
      'vehicleType': instance.vehicleType,
      'status': instance.status,
      'driverId': instance.driverId,
      'driverName': instance.driverName,
      'currentLatitude': instance.currentLatitude,
      'currentLongitude': instance.currentLongitude,
      'capacity': instance.capacity,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastLocationUpdate': instance.lastLocationUpdate?.toIso8601String(),
    };
