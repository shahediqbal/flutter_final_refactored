import 'package:freezed_annotation/freezed_annotation.dart';

part 'location.freezed.dart';

/// Location entity for task locations
@freezed
class Location with _$Location {
  const factory Location({
    required String id,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    required String? phoneNumber,
    required String? contactPerson,
    required DateTime createdAt,
  }) = _Location;
}
