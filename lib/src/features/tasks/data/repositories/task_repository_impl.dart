import 'package:TradeZentrum/src/core/errors/exceptions.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/checklist.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/transportation.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/model_converters.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<Task>>> getTasks({
    int page = 1,
    int limit = 20,
    TaskStatus? status,
  }) async {
    try {
      final models = await remoteDataSource.getTasks(
        page,
        limit,
        status?.name,
      );
      final entities = models.map((model) => taskModelToEntity(model)).toList();
      return Result.success(entities);
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Task>> getTaskById(String taskId) async {
    try {
      final model = await remoteDataSource.getTaskById(taskId);
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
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
  }) async {
    try {
      final model = await remoteDataSource.createTask(
        title: title,
        description: description,
        type: type.name,
        pickupLocation: pickupLocation,
        deliveryLocation: deliveryLocation,
        pickupLatitude: pickupLatitude,
        pickupLongitude: pickupLongitude,
        deliveryLatitude: deliveryLatitude,
        deliveryLongitude: deliveryLongitude,
        isPriority: isPriority,
        notes: notes,
      );
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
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
  }) async {
    try {
      final model = await remoteDataSource.updateTask(
        taskId: taskId,
        title: title,
        description: description,
        type: type.name,
        pickupLocation: pickupLocation,
        deliveryLocation: deliveryLocation,
        pickupLatitude: pickupLatitude,
        pickupLongitude: pickupLongitude,
        deliveryLatitude: deliveryLatitude,
        deliveryLongitude: deliveryLongitude,
        isPriority: isPriority,
        notes: notes,
      );
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Task>> startTask(String taskId) async {
    try {
      final model = await remoteDataSource.startTask(taskId);
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Task>> completeTask(String taskId) async {
    try {
      final model = await remoteDataSource.completeTask(taskId);
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Task>> cancelTask(String taskId) async {
    try {
      final model = await remoteDataSource.cancelTask(taskId);
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteTask(String taskId) async {
    try {
      await remoteDataSource.deleteTask(taskId);
      return Result.success(null);
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Checklist>>> getTaskChecklists(String taskId) async {
    try {
      final models = await remoteDataSource.getTaskChecklists(taskId);
      final entities =
          models.map((model) => checklistModelToEntity(model)).toList();
      return Result.success(entities);
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Checklist>> addChecklist({
    required String taskId,
    required String title,
  }) async {
    try {
      final model = await remoteDataSource.addChecklist(
        taskId: taskId,
        title: title,
      );
      return Result.success(checklistModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<ChecklistItem>> updateChecklistItem({
    required String checklistId,
    required String itemId,
    required bool isCompleted,
  }) async {
    try {
      final model = await remoteDataSource.updateChecklistItem(
        checklistId: checklistId,
        itemId: itemId,
        isCompleted: isCompleted,
      );
      return Result.success(checklistItemModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Location>>> getTaskLocations(String taskId) async {
    try {
      final models = await remoteDataSource.getTaskLocations(taskId);
      final entities =
          models.map((model) => locationModelToEntity(model)).toList();
      return Result.success(entities);
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  // NOTE: getLocations is not part of the TaskRepository interface
  // If needed, add it to the interface

  @override
  Future<Result<Transportation>> getTaskTransportation(String taskId) async {
    try {
      final model = await remoteDataSource.getTaskTransportation(taskId);
      return Result.success(transportationModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  // NOTE: getTransportation is not part of the TaskRepository interface
  // If needed, add it to the interface

  @override
  Future<Result<Task>> assignTaskToTransportation({
    required String taskId,
    required String transportationId,
  }) async {
    try {
      final model = await remoteDataSource.assignTaskToTransportation(
        taskId: taskId,
        transportationId: transportationId,
      );
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<Task>> updateTaskLocation({
    required String taskId,
    required String locationId,
  }) async {
    try {
      final model = await remoteDataSource.updateTaskLocation(
        taskId: taskId,
        locationId: locationId,
      );
      return Result.success(taskModelToEntity(model));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(message: e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(message: e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }
}
