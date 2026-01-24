import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String title,
    required String description,
    required String type, // pickup, delivery, both
    required String status, // pending, in_progress, completed, cancelled
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required DateTime createdAt,
    required DateTime? startedAt,
    required DateTime? completedAt,
    required String? assignedTo,
    required String? transportationId,
    required double? paymentAmount,
    required bool isPriority,
    required List<String>? checklistIds,
    required String? notes,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      type: task.type.name,
      status: task.status.name,
      pickupLocation: task.pickupLocation,
      deliveryLocation: task.deliveryLocation,
      pickupLatitude: task.pickupLatitude,
      pickupLongitude: task.pickupLongitude,
      deliveryLatitude: task.deliveryLatitude,
      deliveryLongitude: task.deliveryLongitude,
      createdAt: task.createdAt,
      startedAt: task.startedAt,
      completedAt: task.completedAt,
      assignedTo: task.assignedTo,
      transportationId: task.transportationId,
      paymentAmount: task.paymentAmount,
      isPriority: task.isPriority,
      checklistIds: task.checklistIds,
      notes: task.notes,
    );
  }

  // TODO: toEntity() - convert model to entity
  // Task toEntity() => Task(...);
}
