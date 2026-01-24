import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

/// Task status enum
enum TaskStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}

/// Task type enum
enum TaskType {
  @JsonValue('pickup')
  pickup,
  @JsonValue('delivery')
  delivery,
  @JsonValue('both')
  both,
}

/// Task entity representing a transportation task
@Freezed(toJson: true)
class Task with _$Task {
  const factory Task({
    required String id,
    required String title,
    required String description,
    required TaskType type,
    required TaskStatus status,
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
  }) = _Task;

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}
