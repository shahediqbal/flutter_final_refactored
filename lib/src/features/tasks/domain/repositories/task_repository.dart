import 'package:TradeZentrum/src/core/errors/result.dart';
import '../entities/task.dart';
import '../entities/checklist.dart';
import '../entities/location.dart';
import '../entities/transportation.dart';

/// Abstract repository for tasks operations
abstract class TaskRepository {
  /// Get all tasks
  Future<Result<List<Task>>> getTasks({
    int page = 1,
    int limit = 20,
    TaskStatus? status,
  });

  /// Get single task by ID
  Future<Result<Task>> getTaskById(String taskId);

  /// Create new task
  Future<Result<Task>> createTask({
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
  });

  /// Update task
  Future<Result<Task>> updateTask({
    required String taskId,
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
  });

  /// Start task (change status to in_progress)
  Future<Result<Task>> startTask(String taskId);

  /// Complete task
  Future<Result<Task>> completeTask(String taskId);

  /// Cancel task
  Future<Result<Task>> cancelTask(String taskId);

  /// Delete task
  Future<Result<void>> deleteTask(String taskId);

  /// Get checklists for task
  Future<Result<List<Checklist>>> getTaskChecklists(String taskId);

  /// Add checklist to task
  Future<Result<Checklist>> addChecklist({
    required String taskId,
    required String title,
  });

  /// Update checklist item
  Future<Result<ChecklistItem>> updateChecklistItem({
    required String checklistId,
    required String itemId,
    required bool isCompleted,
  });

  /// Get all locations
  Future<Result<List<Location>>> getTaskLocations(String taskId);

  /// Get transportation for task
  Future<Result<Transportation>> getTaskTransportation(String taskId);

  /// Assign task to transportation
  Future<Result<Task>> assignTaskToTransportation({
    required String taskId,
    required String transportationId,
  });

  /// Update task location (for tracking)
  Future<Result<Task>> updateTaskLocation({
    required String taskId,
    required String locationId,
  });
}
