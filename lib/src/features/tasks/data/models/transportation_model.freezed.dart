// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transportation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransportationModel _$TransportationModelFromJson(Map<String, dynamic> json) {
  return _TransportationModel.fromJson(json);
}

/// @nodoc
mixin _$TransportationModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get registrationNumber => throw _privateConstructorUsedError;
  String get vehicleType => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get driverId => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  double? get currentLatitude => throw _privateConstructorUsedError;
  double? get currentLongitude => throw _privateConstructorUsedError;
  int get capacity => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get lastLocationUpdate => throw _privateConstructorUsedError;

  /// Serializes this TransportationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransportationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransportationModelCopyWith<TransportationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransportationModelCopyWith<$Res> {
  factory $TransportationModelCopyWith(
          TransportationModel value, $Res Function(TransportationModel) then) =
      _$TransportationModelCopyWithImpl<$Res, TransportationModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String registrationNumber,
      String vehicleType,
      String status,
      String? driverId,
      String? driverName,
      double? currentLatitude,
      double? currentLongitude,
      int capacity,
      DateTime createdAt,
      DateTime? lastLocationUpdate});
}

/// @nodoc
class _$TransportationModelCopyWithImpl<$Res, $Val extends TransportationModel>
    implements $TransportationModelCopyWith<$Res> {
  _$TransportationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransportationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? registrationNumber = null,
    Object? vehicleType = null,
    Object? status = null,
    Object? driverId = freezed,
    Object? driverName = freezed,
    Object? currentLatitude = freezed,
    Object? currentLongitude = freezed,
    Object? capacity = null,
    Object? createdAt = null,
    Object? lastLocationUpdate = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      registrationNumber: null == registrationNumber
          ? _value.registrationNumber
          : registrationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLatitude: freezed == currentLatitude
          ? _value.currentLatitude
          : currentLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      currentLongitude: freezed == currentLongitude
          ? _value.currentLongitude
          : currentLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLocationUpdate: freezed == lastLocationUpdate
          ? _value.lastLocationUpdate
          : lastLocationUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransportationModelImplCopyWith<$Res>
    implements $TransportationModelCopyWith<$Res> {
  factory _$$TransportationModelImplCopyWith(_$TransportationModelImpl value,
          $Res Function(_$TransportationModelImpl) then) =
      __$$TransportationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String registrationNumber,
      String vehicleType,
      String status,
      String? driverId,
      String? driverName,
      double? currentLatitude,
      double? currentLongitude,
      int capacity,
      DateTime createdAt,
      DateTime? lastLocationUpdate});
}

/// @nodoc
class __$$TransportationModelImplCopyWithImpl<$Res>
    extends _$TransportationModelCopyWithImpl<$Res, _$TransportationModelImpl>
    implements _$$TransportationModelImplCopyWith<$Res> {
  __$$TransportationModelImplCopyWithImpl(_$TransportationModelImpl _value,
      $Res Function(_$TransportationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransportationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? registrationNumber = null,
    Object? vehicleType = null,
    Object? status = null,
    Object? driverId = freezed,
    Object? driverName = freezed,
    Object? currentLatitude = freezed,
    Object? currentLongitude = freezed,
    Object? capacity = null,
    Object? createdAt = null,
    Object? lastLocationUpdate = freezed,
  }) {
    return _then(_$TransportationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      registrationNumber: null == registrationNumber
          ? _value.registrationNumber
          : registrationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLatitude: freezed == currentLatitude
          ? _value.currentLatitude
          : currentLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      currentLongitude: freezed == currentLongitude
          ? _value.currentLongitude
          : currentLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLocationUpdate: freezed == lastLocationUpdate
          ? _value.lastLocationUpdate
          : lastLocationUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransportationModelImpl implements _TransportationModel {
  const _$TransportationModelImpl(
      {required this.id,
      required this.name,
      required this.registrationNumber,
      required this.vehicleType,
      required this.status,
      required this.driverId,
      required this.driverName,
      required this.currentLatitude,
      required this.currentLongitude,
      required this.capacity,
      required this.createdAt,
      required this.lastLocationUpdate});

  factory _$TransportationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransportationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String registrationNumber;
  @override
  final String vehicleType;
  @override
  final String status;
  @override
  final String? driverId;
  @override
  final String? driverName;
  @override
  final double? currentLatitude;
  @override
  final double? currentLongitude;
  @override
  final int capacity;
  @override
  final DateTime createdAt;
  @override
  final DateTime? lastLocationUpdate;

  @override
  String toString() {
    return 'TransportationModel(id: $id, name: $name, registrationNumber: $registrationNumber, vehicleType: $vehicleType, status: $status, driverId: $driverId, driverName: $driverName, currentLatitude: $currentLatitude, currentLongitude: $currentLongitude, capacity: $capacity, createdAt: $createdAt, lastLocationUpdate: $lastLocationUpdate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransportationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.currentLatitude, currentLatitude) ||
                other.currentLatitude == currentLatitude) &&
            (identical(other.currentLongitude, currentLongitude) ||
                other.currentLongitude == currentLongitude) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastLocationUpdate, lastLocationUpdate) ||
                other.lastLocationUpdate == lastLocationUpdate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      registrationNumber,
      vehicleType,
      status,
      driverId,
      driverName,
      currentLatitude,
      currentLongitude,
      capacity,
      createdAt,
      lastLocationUpdate);

  /// Create a copy of TransportationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransportationModelImplCopyWith<_$TransportationModelImpl> get copyWith =>
      __$$TransportationModelImplCopyWithImpl<_$TransportationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransportationModelImplToJson(
      this,
    );
  }
}

abstract class _TransportationModel implements TransportationModel {
  const factory _TransportationModel(
      {required final String id,
      required final String name,
      required final String registrationNumber,
      required final String vehicleType,
      required final String status,
      required final String? driverId,
      required final String? driverName,
      required final double? currentLatitude,
      required final double? currentLongitude,
      required final int capacity,
      required final DateTime createdAt,
      required final DateTime? lastLocationUpdate}) = _$TransportationModelImpl;

  factory _TransportationModel.fromJson(Map<String, dynamic> json) =
      _$TransportationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get registrationNumber;
  @override
  String get vehicleType;
  @override
  String get status;
  @override
  String? get driverId;
  @override
  String? get driverName;
  @override
  double? get currentLatitude;
  @override
  double? get currentLongitude;
  @override
  int get capacity;
  @override
  DateTime get createdAt;
  @override
  DateTime? get lastLocationUpdate;

  /// Create a copy of TransportationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransportationModelImplCopyWith<_$TransportationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
