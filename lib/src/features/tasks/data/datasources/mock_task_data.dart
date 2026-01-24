import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/features/tasks/domain/entities/task.dart';

/// Mock data for testing Phase 3 without backend
class MockTaskData {
  static List<Task> getMockTasks() {
    final now = DateTime.now();
    return [
      Task(
        id: '1',
        title: 'Pickup from Warehouse A',
        description: 'Collect electronics shipment',
        type: TaskType.pickup,
        status: TaskStatus.pending,
        pickupLocation: 'Warehouse A, Downtown',
        deliveryLocation: 'Distribution Center',
        pickupLatitude: 40.7128,
        pickupLongitude: -74.0060,
        deliveryLatitude: 40.7580,
        deliveryLongitude: -73.9855,
        createdAt: now,
        startedAt: null,
        completedAt: null,
        assignedTo: null,
        transportationId: null,
        paymentAmount: 50.0,
        isPriority: true,
        checklistIds: null,
        notes: 'Handle with care - fragile items',
      ),
      Task(
        id: '2',
        title: 'Delivery to Client B',
        description: 'Drop off furniture set',
        type: TaskType.delivery,
        status: TaskStatus.inProgress,
        pickupLocation: 'Storage Facility',
        deliveryLocation: 'Client B Office, Midtown',
        pickupLatitude: 40.7489,
        pickupLongitude: -73.9680,
        deliveryLatitude: 40.7505,
        deliveryLongitude: -73.9972,
        createdAt: now.subtract(const Duration(hours: 2)),
        startedAt: now.subtract(const Duration(hours: 1)),
        completedAt: null,
        assignedTo: null,
        transportationId: null,
        paymentAmount: 75.0,
        isPriority: false,
        checklistIds: null,
        notes: null,
      ),
      Task(
        id: '3',
        title: 'Both Pickup and Delivery',
        description: 'Exchange goods with Partner C',
        type: TaskType.both,
        status: TaskStatus.completed,
        pickupLocation: 'Partner C Warehouse',
        deliveryLocation: 'Our Distribution Hub',
        pickupLatitude: 40.6892,
        pickupLongitude: -74.0445,
        deliveryLatitude: 40.7128,
        deliveryLongitude: -74.0060,
        createdAt: now.subtract(const Duration(days: 1)),
        startedAt: now.subtract(const Duration(hours: 12)),
        completedAt: now.subtract(const Duration(hours: 2)),
        assignedTo: null,
        transportationId: null,
        paymentAmount: 100.0,
        isPriority: false,
        checklistIds: null,
        notes: 'Completed on schedule',
      ),
    ];
  }

  /// Get mock task by ID
  static Task? getMockTaskById(String id) {
    try {
      return getMockTasks().firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Create mock task (returns success)
  static Task createMockTask({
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
  }) {
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    return Task(
      id: newId,
      title: title,
      description: description,
      type: type,
      status: TaskStatus.pending,
      pickupLocation: pickupLocation,
      deliveryLocation: deliveryLocation,
      pickupLatitude: pickupLatitude,
      pickupLongitude: pickupLongitude,
      deliveryLatitude: deliveryLatitude,
      deliveryLongitude: deliveryLongitude,
      createdAt: DateTime.now(),
      startedAt: null,
      completedAt: null,
      assignedTo: null,
      transportationId: null,
      paymentAmount: null,
      isPriority: isPriority,
      checklistIds: null,
      notes: notes,
    );
  }
}
