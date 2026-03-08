import 'dart:async';
import 'dart:developer' as developer;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'pending_operation.dart';

/// Service to manage offline operation queue
class OfflineQueueService {
  static const String _queueKey = 'offline_queue';
  static const int _maxRetries = 3;

  static final OfflineQueueService _instance = OfflineQueueService._internal();
  factory OfflineQueueService() => _instance;
  OfflineQueueService._internal();

  final _uuid = const Uuid();

  /// Stream controller for queue changes
  final _queueController = StreamController<List<PendingOperation>>.broadcast();
  Stream<List<PendingOperation>> get queueStream => _queueController.stream;

  /// Get current pending operations count
  Future<int> get pendingCount async {
    final operations = await getQueue();
    return operations.length;
  }

  /// Add operation to queue
  Future<String> enqueue({
    required String endpoint,
    required String method,
    Map<String, dynamic>? data,
    String? description,
  }) async {
    final operationId = _uuid.v4();
    final operation = PendingOperation(
      id: operationId,
      endpoint: endpoint,
      method: method,
      data: data,
      createdAt: DateTime.now(),
      description: description,
    );

    final queue = await getQueue();
    queue.add(operation);
    await _saveQueue(queue);

    developer.log('Queued operation: $operation');
    _queueController.add(queue);

    return operationId;
  }

  /// Get all pending operations
  Future<List<PendingOperation>> getQueue() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_queueKey) ?? '';
      if (jsonString.isEmpty) return [];
      return PendingOperation.decodeList(jsonString);
    } catch (e) {
      developer.log('Error reading queue: $e');
      return [];
    }
  }

  /// Remove operation from queue (after successful sync)
  Future<void> dequeue(String operationId) async {
    final queue = await getQueue();
    queue.removeWhere((op) => op.id == operationId);
    await _saveQueue(queue);
    _queueController.add(queue);
    developer.log('Dequeued operation: $operationId');
  }

  /// Update operation retry count
  Future<void> markRetry(String operationId) async {
    final queue = await getQueue();
    final index = queue.indexWhere((op) => op.id == operationId);
    if (index != -1) {
      final operation = queue[index];
      if (operation.retryCount >= _maxRetries) {
        // Remove after max retries
        queue.removeAt(index);
        developer.log('Removed operation after max retries: $operationId');
      } else {
        queue[index] = operation.copyWithRetry();
        developer.log(
            'Marked retry for operation: $operationId (${operation.retryCount + 1}/$_maxRetries)');
      }
      await _saveQueue(queue);
      _queueController.add(queue);
    }
  }

  /// Clear all pending operations
  Future<void> clearQueue() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_queueKey);
    _queueController.add([]);
    developer.log('Queue cleared');
  }

  /// Save queue to storage
  Future<void> _saveQueue(List<PendingOperation> queue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_queueKey, PendingOperation.encodeList(queue));
  }

  /// Dispose stream controller
  void dispose() {
    _queueController.close();
  }
}
