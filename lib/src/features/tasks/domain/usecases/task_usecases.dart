import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Get tasks use case
class GetTasksUseCase {
  final TaskRepository repository;

  GetTasksUseCase(this.repository);

  Future<Result<List<Task>>> call({
    int page = 1,
    int limit = 20,
    TaskStatus? status,
  }) async {
    return repository.getTasks(page: page, limit: limit, status: status);
  }
}

/// Get single task use case
class GetTaskByIdUseCase {
  final TaskRepository repository;

  GetTaskByIdUseCase(this.repository);

  Future<Result<Task>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.getTaskById(taskId);
  }
}

/// Create task use case
class CreateTaskUseCase {
  final TaskRepository repository;

  CreateTaskUseCase(this.repository);

  Future<Result<Task>> call({
    required String title,
    required String description,
    required TaskType type,
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required bool isPriority,
    String? notes,
  }) async {
    if (title.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Title cannot be empty'));
    }
    if (description.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Description cannot be empty'));
    }

    return repository.createTask(
      title: title,
      description: description,
      type: type,
      pickupLocation: pickupLocation,
      deliveryLocation: deliveryLocation,
      pickupLatitude: pickupLatitude,
      pickupLongitude: pickupLongitude,
      deliveryLatitude: deliveryLatitude,
      deliveryLongitude: deliveryLongitude,
      isPriority: isPriority,
      notes: notes,
    );
  }
}

/// Update task use case
class UpdateTaskUseCase {
  final TaskRepository repository;

  UpdateTaskUseCase(this.repository);

  Future<Result<Task>> call({
    required String taskId,
    String? title,
    String? description,
    TaskStatus? status,
    String? notes,
  }) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }

    // For now, return a validation error since we don't have all required fields
    return Result.failure(Failure.validation(
        message: 'Update task feature not fully implemented'));
  }
}

/// Start task use case
class StartTaskUseCase {
  final TaskRepository repository;

  StartTaskUseCase(this.repository);

  Future<Result<Task>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.startTask(taskId);
  }
}

/// Complete task use case
class CompleteTaskUseCase {
  final TaskRepository repository;

  CompleteTaskUseCase(this.repository);

  Future<Result<Task>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.completeTask(taskId);
  }
}

/// Cancel task use case
class CancelTaskUseCase {
  final TaskRepository repository;

  CancelTaskUseCase(this.repository);

  Future<Result<Task>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.cancelTask(taskId);
  }
}

/// Delete task use case
class DeleteTaskUseCase {
  final TaskRepository repository;

  DeleteTaskUseCase(this.repository);

  Future<Result<void>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.deleteTask(taskId);
  }
}
