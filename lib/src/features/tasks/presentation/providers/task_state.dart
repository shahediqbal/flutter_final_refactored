import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task.dart';

part 'task_state.freezed.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.idle() = _Idle;

  const factory TaskState.loading() = _Loading;

  const factory TaskState.tasksLoaded(List<Task> tasks) = _TasksLoaded;

  const factory TaskState.taskLoaded(Task task) = _TaskLoaded;

  const factory TaskState.taskCreated(Task task) = _TaskCreated;

  const factory TaskState.taskUpdated(Task task) = _TaskUpdated;

  const factory TaskState.taskStarted(Task task) = _TaskStarted;

  const factory TaskState.taskCompleted(Task task) = _TaskCompleted;

  const factory TaskState.taskCancelled(Task task) = _TaskCancelled;

  const factory TaskState.taskDeleted() = _TaskDeleted;

  const factory TaskState.error(String message) = _Error;

  const factory TaskState.validationError(String message) = _ValidationError;
}
