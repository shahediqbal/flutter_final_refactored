// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChecklistItemModel _$ChecklistItemModelFromJson(Map<String, dynamic> json) {
  return _ChecklistItemModel.fromJson(json);
}

/// @nodoc
mixin _$ChecklistItemModel {
  String get id => throw _privateConstructorUsedError;
  String get taskId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this ChecklistItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChecklistItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChecklistItemModelCopyWith<ChecklistItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChecklistItemModelCopyWith<$Res> {
  factory $ChecklistItemModelCopyWith(
          ChecklistItemModel value, $Res Function(ChecklistItemModel) then) =
      _$ChecklistItemModelCopyWithImpl<$Res, ChecklistItemModel>;
  @useResult
  $Res call(
      {String id,
      String taskId,
      String title,
      bool isCompleted,
      DateTime createdAt,
      DateTime? completedAt});
}

/// @nodoc
class _$ChecklistItemModelCopyWithImpl<$Res, $Val extends ChecklistItemModel>
    implements $ChecklistItemModelCopyWith<$Res> {
  _$ChecklistItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChecklistItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? title = null,
    Object? isCompleted = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChecklistItemModelImplCopyWith<$Res>
    implements $ChecklistItemModelCopyWith<$Res> {
  factory _$$ChecklistItemModelImplCopyWith(_$ChecklistItemModelImpl value,
          $Res Function(_$ChecklistItemModelImpl) then) =
      __$$ChecklistItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String taskId,
      String title,
      bool isCompleted,
      DateTime createdAt,
      DateTime? completedAt});
}

/// @nodoc
class __$$ChecklistItemModelImplCopyWithImpl<$Res>
    extends _$ChecklistItemModelCopyWithImpl<$Res, _$ChecklistItemModelImpl>
    implements _$$ChecklistItemModelImplCopyWith<$Res> {
  __$$ChecklistItemModelImplCopyWithImpl(_$ChecklistItemModelImpl _value,
      $Res Function(_$ChecklistItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChecklistItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? title = null,
    Object? isCompleted = null,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_$ChecklistItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChecklistItemModelImpl implements _ChecklistItemModel {
  const _$ChecklistItemModelImpl(
      {required this.id,
      required this.taskId,
      required this.title,
      required this.isCompleted,
      required this.createdAt,
      required this.completedAt});

  factory _$ChecklistItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChecklistItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String taskId;
  @override
  final String title;
  @override
  final bool isCompleted;
  @override
  final DateTime createdAt;
  @override
  final DateTime? completedAt;

  @override
  String toString() {
    return 'ChecklistItemModel(id: $id, taskId: $taskId, title: $title, isCompleted: $isCompleted, createdAt: $createdAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChecklistItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, taskId, title, isCompleted, createdAt, completedAt);

  /// Create a copy of ChecklistItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChecklistItemModelImplCopyWith<_$ChecklistItemModelImpl> get copyWith =>
      __$$ChecklistItemModelImplCopyWithImpl<_$ChecklistItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChecklistItemModelImplToJson(
      this,
    );
  }
}

abstract class _ChecklistItemModel implements ChecklistItemModel {
  const factory _ChecklistItemModel(
      {required final String id,
      required final String taskId,
      required final String title,
      required final bool isCompleted,
      required final DateTime createdAt,
      required final DateTime? completedAt}) = _$ChecklistItemModelImpl;

  factory _ChecklistItemModel.fromJson(Map<String, dynamic> json) =
      _$ChecklistItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get taskId;
  @override
  String get title;
  @override
  bool get isCompleted;
  @override
  DateTime get createdAt;
  @override
  DateTime? get completedAt;

  /// Create a copy of ChecklistItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChecklistItemModelImplCopyWith<_$ChecklistItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChecklistModel _$ChecklistModelFromJson(Map<String, dynamic> json) {
  return _ChecklistModel.fromJson(json);
}

/// @nodoc
mixin _$ChecklistModel {
  String get id => throw _privateConstructorUsedError;
  String get taskId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  List<ChecklistItemModel> get items => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ChecklistModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChecklistModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChecklistModelCopyWith<ChecklistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChecklistModelCopyWith<$Res> {
  factory $ChecklistModelCopyWith(
          ChecklistModel value, $Res Function(ChecklistModel) then) =
      _$ChecklistModelCopyWithImpl<$Res, ChecklistModel>;
  @useResult
  $Res call(
      {String id,
      String taskId,
      String title,
      List<ChecklistItemModel> items,
      DateTime createdAt});
}

/// @nodoc
class _$ChecklistModelCopyWithImpl<$Res, $Val extends ChecklistModel>
    implements $ChecklistModelCopyWith<$Res> {
  _$ChecklistModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChecklistModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? title = null,
    Object? items = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ChecklistItemModel>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChecklistModelImplCopyWith<$Res>
    implements $ChecklistModelCopyWith<$Res> {
  factory _$$ChecklistModelImplCopyWith(_$ChecklistModelImpl value,
          $Res Function(_$ChecklistModelImpl) then) =
      __$$ChecklistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String taskId,
      String title,
      List<ChecklistItemModel> items,
      DateTime createdAt});
}

/// @nodoc
class __$$ChecklistModelImplCopyWithImpl<$Res>
    extends _$ChecklistModelCopyWithImpl<$Res, _$ChecklistModelImpl>
    implements _$$ChecklistModelImplCopyWith<$Res> {
  __$$ChecklistModelImplCopyWithImpl(
      _$ChecklistModelImpl _value, $Res Function(_$ChecklistModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChecklistModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? title = null,
    Object? items = null,
    Object? createdAt = null,
  }) {
    return _then(_$ChecklistModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      taskId: null == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ChecklistItemModel>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChecklistModelImpl implements _ChecklistModel {
  const _$ChecklistModelImpl(
      {required this.id,
      required this.taskId,
      required this.title,
      required final List<ChecklistItemModel> items,
      required this.createdAt})
      : _items = items;

  factory _$ChecklistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChecklistModelImplFromJson(json);

  @override
  final String id;
  @override
  final String taskId;
  @override
  final String title;
  final List<ChecklistItemModel> _items;
  @override
  List<ChecklistItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'ChecklistModel(id: $id, taskId: $taskId, title: $title, items: $items, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChecklistModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, taskId, title,
      const DeepCollectionEquality().hash(_items), createdAt);

  /// Create a copy of ChecklistModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChecklistModelImplCopyWith<_$ChecklistModelImpl> get copyWith =>
      __$$ChecklistModelImplCopyWithImpl<_$ChecklistModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChecklistModelImplToJson(
      this,
    );
  }
}

abstract class _ChecklistModel implements ChecklistModel {
  const factory _ChecklistModel(
      {required final String id,
      required final String taskId,
      required final String title,
      required final List<ChecklistItemModel> items,
      required final DateTime createdAt}) = _$ChecklistModelImpl;

  factory _ChecklistModel.fromJson(Map<String, dynamic> json) =
      _$ChecklistModelImpl.fromJson;

  @override
  String get id;
  @override
  String get taskId;
  @override
  String get title;
  @override
  List<ChecklistItemModel> get items;
  @override
  DateTime get createdAt;

  /// Create a copy of ChecklistModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChecklistModelImplCopyWith<_$ChecklistModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
