// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TaskState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskStateCopyWith<$Res> {
  factory $TaskStateCopyWith(TaskState value, $Res Function(TaskState) then) =
      _$TaskStateCopyWithImpl<$Res, TaskState>;
}

/// @nodoc
class _$TaskStateCopyWithImpl<$Res, $Val extends TaskState>
    implements $TaskStateCopyWith<$Res> {
  _$TaskStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleImplCopyWith<$Res> {
  factory _$$IdleImplCopyWith(
          _$IdleImpl value, $Res Function(_$IdleImpl) then) =
      __$$IdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$IdleImpl>
    implements _$$IdleImplCopyWith<$Res> {
  __$$IdleImplCopyWithImpl(_$IdleImpl _value, $Res Function(_$IdleImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$IdleImpl implements _Idle {
  const _$IdleImpl();

  @override
  String toString() {
    return 'TaskState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class _Idle implements TaskState {
  const factory _Idle() = _$IdleImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'TaskState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements TaskState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$TasksLoadedImplCopyWith<$Res> {
  factory _$$TasksLoadedImplCopyWith(
          _$TasksLoadedImpl value, $Res Function(_$TasksLoadedImpl) then) =
      __$$TasksLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Task> tasks});
}

/// @nodoc
class __$$TasksLoadedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TasksLoadedImpl>
    implements _$$TasksLoadedImplCopyWith<$Res> {
  __$$TasksLoadedImplCopyWithImpl(
      _$TasksLoadedImpl _value, $Res Function(_$TasksLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tasks = null,
  }) {
    return _then(_$TasksLoadedImpl(
      null == tasks
          ? _value._tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as List<Task>,
    ));
  }
}

/// @nodoc

class _$TasksLoadedImpl implements _TasksLoaded {
  const _$TasksLoadedImpl(final List<Task> tasks) : _tasks = tasks;

  final List<Task> _tasks;
  @override
  List<Task> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  String toString() {
    return 'TaskState.tasksLoaded(tasks: $tasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TasksLoadedImpl &&
            const DeepCollectionEquality().equals(other._tasks, _tasks));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tasks));

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TasksLoadedImplCopyWith<_$TasksLoadedImpl> get copyWith =>
      __$$TasksLoadedImplCopyWithImpl<_$TasksLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return tasksLoaded(tasks);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return tasksLoaded?.call(tasks);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (tasksLoaded != null) {
      return tasksLoaded(tasks);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return tasksLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return tasksLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (tasksLoaded != null) {
      return tasksLoaded(this);
    }
    return orElse();
  }
}

abstract class _TasksLoaded implements TaskState {
  const factory _TasksLoaded(final List<Task> tasks) = _$TasksLoadedImpl;

  List<Task> get tasks;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TasksLoadedImplCopyWith<_$TasksLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskLoadedImplCopyWith<$Res> {
  factory _$$TaskLoadedImplCopyWith(
          _$TaskLoadedImpl value, $Res Function(_$TaskLoadedImpl) then) =
      __$$TaskLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskLoadedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskLoadedImpl>
    implements _$$TaskLoadedImplCopyWith<$Res> {
  __$$TaskLoadedImplCopyWithImpl(
      _$TaskLoadedImpl _value, $Res Function(_$TaskLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskLoadedImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskLoadedImpl implements _TaskLoaded {
  const _$TaskLoadedImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskLoaded(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskLoadedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskLoadedImplCopyWith<_$TaskLoadedImpl> get copyWith =>
      __$$TaskLoadedImplCopyWithImpl<_$TaskLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskLoaded(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskLoaded?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskLoaded != null) {
      return taskLoaded(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskLoaded != null) {
      return taskLoaded(this);
    }
    return orElse();
  }
}

abstract class _TaskLoaded implements TaskState {
  const factory _TaskLoaded(final Task task) = _$TaskLoadedImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskLoadedImplCopyWith<_$TaskLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskCreatedImplCopyWith<$Res> {
  factory _$$TaskCreatedImplCopyWith(
          _$TaskCreatedImpl value, $Res Function(_$TaskCreatedImpl) then) =
      __$$TaskCreatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskCreatedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskCreatedImpl>
    implements _$$TaskCreatedImplCopyWith<$Res> {
  __$$TaskCreatedImplCopyWithImpl(
      _$TaskCreatedImpl _value, $Res Function(_$TaskCreatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskCreatedImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskCreatedImpl implements _TaskCreated {
  const _$TaskCreatedImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskCreated(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskCreatedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskCreatedImplCopyWith<_$TaskCreatedImpl> get copyWith =>
      __$$TaskCreatedImplCopyWithImpl<_$TaskCreatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskCreated(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskCreated?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskCreated != null) {
      return taskCreated(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskCreated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskCreated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskCreated != null) {
      return taskCreated(this);
    }
    return orElse();
  }
}

abstract class _TaskCreated implements TaskState {
  const factory _TaskCreated(final Task task) = _$TaskCreatedImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskCreatedImplCopyWith<_$TaskCreatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskUpdatedImplCopyWith<$Res> {
  factory _$$TaskUpdatedImplCopyWith(
          _$TaskUpdatedImpl value, $Res Function(_$TaskUpdatedImpl) then) =
      __$$TaskUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskUpdatedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskUpdatedImpl>
    implements _$$TaskUpdatedImplCopyWith<$Res> {
  __$$TaskUpdatedImplCopyWithImpl(
      _$TaskUpdatedImpl _value, $Res Function(_$TaskUpdatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskUpdatedImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskUpdatedImpl implements _TaskUpdated {
  const _$TaskUpdatedImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskUpdated(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskUpdatedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskUpdatedImplCopyWith<_$TaskUpdatedImpl> get copyWith =>
      __$$TaskUpdatedImplCopyWithImpl<_$TaskUpdatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskUpdated(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskUpdated?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskUpdated != null) {
      return taskUpdated(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskUpdated != null) {
      return taskUpdated(this);
    }
    return orElse();
  }
}

abstract class _TaskUpdated implements TaskState {
  const factory _TaskUpdated(final Task task) = _$TaskUpdatedImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskUpdatedImplCopyWith<_$TaskUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskStartedImplCopyWith<$Res> {
  factory _$$TaskStartedImplCopyWith(
          _$TaskStartedImpl value, $Res Function(_$TaskStartedImpl) then) =
      __$$TaskStartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskStartedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskStartedImpl>
    implements _$$TaskStartedImplCopyWith<$Res> {
  __$$TaskStartedImplCopyWithImpl(
      _$TaskStartedImpl _value, $Res Function(_$TaskStartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskStartedImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskStartedImpl implements _TaskStarted {
  const _$TaskStartedImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskStarted(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskStartedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskStartedImplCopyWith<_$TaskStartedImpl> get copyWith =>
      __$$TaskStartedImplCopyWithImpl<_$TaskStartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskStarted(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskStarted?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskStarted != null) {
      return taskStarted(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskStarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskStarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskStarted != null) {
      return taskStarted(this);
    }
    return orElse();
  }
}

abstract class _TaskStarted implements TaskState {
  const factory _TaskStarted(final Task task) = _$TaskStartedImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskStartedImplCopyWith<_$TaskStartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskCompletedImplCopyWith<$Res> {
  factory _$$TaskCompletedImplCopyWith(
          _$TaskCompletedImpl value, $Res Function(_$TaskCompletedImpl) then) =
      __$$TaskCompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskCompletedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskCompletedImpl>
    implements _$$TaskCompletedImplCopyWith<$Res> {
  __$$TaskCompletedImplCopyWithImpl(
      _$TaskCompletedImpl _value, $Res Function(_$TaskCompletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskCompletedImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskCompletedImpl implements _TaskCompleted {
  const _$TaskCompletedImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskCompleted(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskCompletedImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskCompletedImplCopyWith<_$TaskCompletedImpl> get copyWith =>
      __$$TaskCompletedImplCopyWithImpl<_$TaskCompletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskCompleted(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskCompleted?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskCompleted != null) {
      return taskCompleted(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskCompleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskCompleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskCompleted != null) {
      return taskCompleted(this);
    }
    return orElse();
  }
}

abstract class _TaskCompleted implements TaskState {
  const factory _TaskCompleted(final Task task) = _$TaskCompletedImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskCompletedImplCopyWith<_$TaskCompletedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskCancelledImplCopyWith<$Res> {
  factory _$$TaskCancelledImplCopyWith(
          _$TaskCancelledImpl value, $Res Function(_$TaskCancelledImpl) then) =
      __$$TaskCancelledImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Task task});

  $TaskCopyWith<$Res> get task;
}

/// @nodoc
class __$$TaskCancelledImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskCancelledImpl>
    implements _$$TaskCancelledImplCopyWith<$Res> {
  __$$TaskCancelledImplCopyWithImpl(
      _$TaskCancelledImpl _value, $Res Function(_$TaskCancelledImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
  }) {
    return _then(_$TaskCancelledImpl(
      null == task
          ? _value.task
          : task // ignore: cast_nullable_to_non_nullable
              as Task,
    ));
  }

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskCopyWith<$Res> get task {
    return $TaskCopyWith<$Res>(_value.task, (value) {
      return _then(_value.copyWith(task: value));
    });
  }
}

/// @nodoc

class _$TaskCancelledImpl implements _TaskCancelled {
  const _$TaskCancelledImpl(this.task);

  @override
  final Task task;

  @override
  String toString() {
    return 'TaskState.taskCancelled(task: $task)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskCancelledImpl &&
            (identical(other.task, task) || other.task == task));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskCancelledImplCopyWith<_$TaskCancelledImpl> get copyWith =>
      __$$TaskCancelledImplCopyWithImpl<_$TaskCancelledImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskCancelled(task);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskCancelled?.call(task);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskCancelled != null) {
      return taskCancelled(task);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskCancelled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskCancelled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskCancelled != null) {
      return taskCancelled(this);
    }
    return orElse();
  }
}

abstract class _TaskCancelled implements TaskState {
  const factory _TaskCancelled(final Task task) = _$TaskCancelledImpl;

  Task get task;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskCancelledImplCopyWith<_$TaskCancelledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TaskDeletedImplCopyWith<$Res> {
  factory _$$TaskDeletedImplCopyWith(
          _$TaskDeletedImpl value, $Res Function(_$TaskDeletedImpl) then) =
      __$$TaskDeletedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TaskDeletedImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$TaskDeletedImpl>
    implements _$$TaskDeletedImplCopyWith<$Res> {
  __$$TaskDeletedImplCopyWithImpl(
      _$TaskDeletedImpl _value, $Res Function(_$TaskDeletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TaskDeletedImpl implements _TaskDeleted {
  const _$TaskDeletedImpl();

  @override
  String toString() {
    return 'TaskState.taskDeleted()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TaskDeletedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return taskDeleted();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return taskDeleted?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (taskDeleted != null) {
      return taskDeleted();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return taskDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return taskDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (taskDeleted != null) {
      return taskDeleted(this);
    }
    return orElse();
  }
}

abstract class _TaskDeleted implements TaskState {
  const factory _TaskDeleted() = _$TaskDeletedImpl;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'TaskState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements TaskState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidationErrorImplCopyWith<$Res> {
  factory _$$ValidationErrorImplCopyWith(_$ValidationErrorImpl value,
          $Res Function(_$ValidationErrorImpl) then) =
      __$$ValidationErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ValidationErrorImplCopyWithImpl<$Res>
    extends _$TaskStateCopyWithImpl<$Res, _$ValidationErrorImpl>
    implements _$$ValidationErrorImplCopyWith<$Res> {
  __$$ValidationErrorImplCopyWithImpl(
      _$ValidationErrorImpl _value, $Res Function(_$ValidationErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ValidationErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ValidationErrorImpl implements _ValidationError {
  const _$ValidationErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'TaskState.validationError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationErrorImplCopyWith<_$ValidationErrorImpl> get copyWith =>
      __$$ValidationErrorImplCopyWithImpl<_$ValidationErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loading,
    required TResult Function(List<Task> tasks) tasksLoaded,
    required TResult Function(Task task) taskLoaded,
    required TResult Function(Task task) taskCreated,
    required TResult Function(Task task) taskUpdated,
    required TResult Function(Task task) taskStarted,
    required TResult Function(Task task) taskCompleted,
    required TResult Function(Task task) taskCancelled,
    required TResult Function() taskDeleted,
    required TResult Function(String message) error,
    required TResult Function(String message) validationError,
  }) {
    return validationError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loading,
    TResult? Function(List<Task> tasks)? tasksLoaded,
    TResult? Function(Task task)? taskLoaded,
    TResult? Function(Task task)? taskCreated,
    TResult? Function(Task task)? taskUpdated,
    TResult? Function(Task task)? taskStarted,
    TResult? Function(Task task)? taskCompleted,
    TResult? Function(Task task)? taskCancelled,
    TResult? Function()? taskDeleted,
    TResult? Function(String message)? error,
    TResult? Function(String message)? validationError,
  }) {
    return validationError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loading,
    TResult Function(List<Task> tasks)? tasksLoaded,
    TResult Function(Task task)? taskLoaded,
    TResult Function(Task task)? taskCreated,
    TResult Function(Task task)? taskUpdated,
    TResult Function(Task task)? taskStarted,
    TResult Function(Task task)? taskCompleted,
    TResult Function(Task task)? taskCancelled,
    TResult Function()? taskDeleted,
    TResult Function(String message)? error,
    TResult Function(String message)? validationError,
    required TResult orElse(),
  }) {
    if (validationError != null) {
      return validationError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_Loading value) loading,
    required TResult Function(_TasksLoaded value) tasksLoaded,
    required TResult Function(_TaskLoaded value) taskLoaded,
    required TResult Function(_TaskCreated value) taskCreated,
    required TResult Function(_TaskUpdated value) taskUpdated,
    required TResult Function(_TaskStarted value) taskStarted,
    required TResult Function(_TaskCompleted value) taskCompleted,
    required TResult Function(_TaskCancelled value) taskCancelled,
    required TResult Function(_TaskDeleted value) taskDeleted,
    required TResult Function(_Error value) error,
    required TResult Function(_ValidationError value) validationError,
  }) {
    return validationError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_TasksLoaded value)? tasksLoaded,
    TResult? Function(_TaskLoaded value)? taskLoaded,
    TResult? Function(_TaskCreated value)? taskCreated,
    TResult? Function(_TaskUpdated value)? taskUpdated,
    TResult? Function(_TaskStarted value)? taskStarted,
    TResult? Function(_TaskCompleted value)? taskCompleted,
    TResult? Function(_TaskCancelled value)? taskCancelled,
    TResult? Function(_TaskDeleted value)? taskDeleted,
    TResult? Function(_Error value)? error,
    TResult? Function(_ValidationError value)? validationError,
  }) {
    return validationError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_Loading value)? loading,
    TResult Function(_TasksLoaded value)? tasksLoaded,
    TResult Function(_TaskLoaded value)? taskLoaded,
    TResult Function(_TaskCreated value)? taskCreated,
    TResult Function(_TaskUpdated value)? taskUpdated,
    TResult Function(_TaskStarted value)? taskStarted,
    TResult Function(_TaskCompleted value)? taskCompleted,
    TResult Function(_TaskCancelled value)? taskCancelled,
    TResult Function(_TaskDeleted value)? taskDeleted,
    TResult Function(_Error value)? error,
    TResult Function(_ValidationError value)? validationError,
    required TResult orElse(),
  }) {
    if (validationError != null) {
      return validationError(this);
    }
    return orElse();
  }
}

abstract class _ValidationError implements TaskState {
  const factory _ValidationError(final String message) = _$ValidationErrorImpl;

  String get message;

  /// Create a copy of TaskState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidationErrorImplCopyWith<_$ValidationErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
