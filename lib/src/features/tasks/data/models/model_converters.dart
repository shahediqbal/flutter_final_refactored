import '../../domain/entities/task.dart';
import '../../domain/entities/checklist.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/transportation.dart';
import 'task_model.dart';
import 'checklist_model.dart';
import 'location_model.dart';
import 'transportation_model.dart';

/// Converts TaskModel to Task entity
Task taskModelToEntity(TaskModel model) {
  return Task(
    id: model.id,
    title: model.title,
    description: model.description,
    type: TaskType.values.byName(model.type),
    status: TaskStatus.values.byName(model.status),
    pickupLocation: model.pickupLocation,
    deliveryLocation: model.deliveryLocation,
    pickupLatitude: model.pickupLatitude,
    pickupLongitude: model.pickupLongitude,
    deliveryLatitude: model.deliveryLatitude,
    deliveryLongitude: model.deliveryLongitude,
    createdAt: model.createdAt,
    startedAt: model.startedAt,
    completedAt: model.completedAt,
    assignedTo: model.assignedTo,
    transportationId: model.transportationId,
    paymentAmount: model.paymentAmount,
    isPriority: model.isPriority,
    checklistIds: model.checklistIds,
    notes: model.notes,
  );
}

/// Converts ChecklistItemModel to ChecklistItem entity
ChecklistItem checklistItemModelToEntity(ChecklistItemModel model) {
  return ChecklistItem(
    id: model.id,
    title: model.title,
    isCompleted: model.isCompleted,
    taskId: model.taskId,
    createdAt: DateTime.now(),
    completedAt: null,
  );
}

/// Converts ChecklistModel to Checklist entity
Checklist checklistModelToEntity(ChecklistModel model) {
  return Checklist(
    id: model.id,
    taskId: model.taskId,
    title: model.title,
    items: model.items.map(checklistItemModelToEntity).toList(),
    createdAt: model.createdAt,
  );
}

/// Converts LocationModel to Location entity
Location locationModelToEntity(LocationModel model) {
  return Location(
    id: model.id,
    name: model.name,
    address: model.address,
    latitude: model.latitude,
    longitude: model.longitude,
    phoneNumber: model.phoneNumber,
    contactPerson: model.contactPerson,
    createdAt: model.createdAt,
  );
}

/// Converts TransportationModel to Transportation entity
Transportation transportationModelToEntity(TransportationModel model) {
  return Transportation(
    id: model.id,
    name: model.name,
    registrationNumber: model.registrationNumber,
    vehicleType: model.vehicleType,
    status: TransportationStatus.values.byName(model.status),
    driverId: model.driverId,
    driverName: model.driverName,
    currentLatitude: model.currentLatitude,
    currentLongitude: model.currentLongitude,
    capacity: model.capacity,
    createdAt: model.createdAt,
    lastLocationUpdate: model.lastLocationUpdate,
  );
}
