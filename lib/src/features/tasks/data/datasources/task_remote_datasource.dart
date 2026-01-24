import 'package:TradeZentrum/src/core/network/dio_client.dart';
import '../models/task_model.dart';
import '../models/checklist_model.dart';
import '../models/location_model.dart';
import '../models/transportation_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks(
    int page,
    int limit, [
    String? status,
  ]);

  Future<TaskModel> getTaskById(String taskId);

  Future<TaskModel> createTask({
    required String title,
    required String description,
    required String type,
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required bool isPriority,
    String? notes,
  });

  Future<TaskModel> updateTask({
    required String taskId,
    required String title,
    required String description,
    required String type,
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required bool isPriority,
    String? notes,
  });

  Future<TaskModel> startTask(String taskId);

  Future<TaskModel> completeTask(String taskId);

  Future<TaskModel> cancelTask(String taskId);

  Future<void> deleteTask(String taskId);

  Future<List<ChecklistModel>> getTaskChecklists(String taskId);

  Future<ChecklistModel> addChecklist({
    required String taskId,
    required String title,
  });

  Future<ChecklistItemModel> updateChecklistItem({
    required String checklistId,
    required String itemId,
    required bool isCompleted,
  });

  Future<List<LocationModel>> getTaskLocations(String taskId);

  Future<TransportationModel> getTaskTransportation(String taskId);

  Future<TaskModel> assignTaskToTransportation({
    required String taskId,
    required String transportationId,
  });

  Future<TaskModel> updateTaskLocation({
    required String taskId,
    required String locationId,
  });
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final DioClient dioClient;

  TaskRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<TaskModel>> getTasks(int page, int limit,
      [String? status]) async {
    try {
      final queryParams = {
        'page': page,
        'limit': limit,
        if (status != null) 'status': status,
      };

      final response = await dioClient.get(
        '/tasks',
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => TaskModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> getTaskById(String taskId) async {
    try {
      final response = await dioClient.get('/tasks/$taskId');
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> createTask({
    required String title,
    required String description,
    required String type,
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
      final payload = {
        'title': title,
        'description': description,
        'type': type,
        'pickupLocation': pickupLocation,
        'deliveryLocation': deliveryLocation,
        'pickupLatitude': pickupLatitude,
        'pickupLongitude': pickupLongitude,
        'deliveryLatitude': deliveryLatitude,
        'deliveryLongitude': deliveryLongitude,
        'isPriority': isPriority,
        if (notes != null) 'notes': notes,
      };

      final response = await dioClient.post('/tasks', data: payload);
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> updateTask({
    required String taskId,
    required String title,
    required String description,
    required String type,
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
      final payload = {
        'title': title,
        'description': description,
        'type': type,
        'pickupLocation': pickupLocation,
        'deliveryLocation': deliveryLocation,
        'pickupLatitude': pickupLatitude,
        'pickupLongitude': pickupLongitude,
        'deliveryLatitude': deliveryLatitude,
        'deliveryLongitude': deliveryLongitude,
        'isPriority': isPriority,
        if (notes != null) 'notes': notes,
      };

      final response = await dioClient.put('/tasks/$taskId', data: payload);
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> startTask(String taskId) async {
    try {
      final response = await dioClient.post(
        '/tasks/$taskId/start',
        data: {},
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> completeTask(String taskId) async {
    try {
      final response = await dioClient.post(
        '/tasks/$taskId/complete',
        data: {},
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> cancelTask(String taskId) async {
    try {
      final response = await dioClient.post(
        '/tasks/$taskId/cancel',
        data: {},
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteTask(String taskId) async {
    try {
      await dioClient.delete('/tasks/$taskId');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ChecklistModel>> getTaskChecklists(String taskId) async {
    try {
      final response = await dioClient.get('/tasks/$taskId/checklists');
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => ChecklistModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ChecklistModel> addChecklist({
    required String taskId,
    required String title,
  }) async {
    try {
      final payload = {'title': title};
      final response = await dioClient.post(
        '/tasks/$taskId/checklists',
        data: payload,
      );
      return ChecklistModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ChecklistItemModel> updateChecklistItem({
    required String checklistId,
    required String itemId,
    required bool isCompleted,
  }) async {
    try {
      final payload = {'isCompleted': isCompleted};
      final response = await dioClient.put(
        '/checklists/$checklistId/items/$itemId',
        data: payload,
      );
      return ChecklistItemModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<LocationModel>> getTaskLocations(String taskId) async {
    try {
      final response = await dioClient.get('/tasks/$taskId/locations');
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => LocationModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TransportationModel> getTaskTransportation(String taskId) async {
    try {
      final response = await dioClient.get('/tasks/$taskId/transportation');
      return TransportationModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> assignTaskToTransportation({
    required String taskId,
    required String transportationId,
  }) async {
    try {
      final payload = {'transportationId': transportationId};
      final response = await dioClient.post(
        '/tasks/$taskId/assign-transportation',
        data: payload,
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TaskModel> updateTaskLocation({
    required String taskId,
    required String locationId,
  }) async {
    try {
      final payload = {'locationId': locationId};
      final response = await dioClient.put(
        '/tasks/$taskId/location',
        data: payload,
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}
