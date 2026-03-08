import 'dart:async';
import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/services/storage_service.dart';
import 'package:TradeZentrum/app/utils/storage_key.dart';
import 'connectivity_service.dart';
import 'offline_queue_service.dart';
import 'pending_operation.dart';

/// Sync status for UI indicators
enum SyncStatus {
  idle,
  syncing,
  synced,
  pending,
  error,
}

/// Service to sync pending operations when online
class SyncService {
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  final OfflineQueueService _queueService = OfflineQueueService();
  final ConnectivityService _connectivityService = ConnectivityService();
  final Dio _dio = Dio();
  final ApiUrl _apiUrl = ApiUrl();

  StreamSubscription<bool>? _connectivitySubscription;
  bool _isSyncing = false;

  /// Stream controller for sync status
  final _syncStatusController = StreamController<SyncStatus>.broadcast();
  Stream<SyncStatus> get syncStatusStream => _syncStatusController.stream;

  SyncStatus _currentStatus = SyncStatus.idle;
  SyncStatus get currentStatus => _currentStatus;

  /// Initialize sync service
  Future<void> initialize() async {
    await _connectivityService.initialize();

    // Listen for connectivity changes
    _connectivitySubscription =
        _connectivityService.connectivityStream.listen((isOnline) {
      if (isOnline) {
        developer.log('Back online - triggering sync');
        syncPendingOperations();
      }
    });

    // Check if there are pending operations
    final pendingCount = await _queueService.pendingCount;
    if (pendingCount > 0) {
      _updateStatus(SyncStatus.pending);
      // Try to sync if online
      if (_connectivityService.isOnline) {
        syncPendingOperations();
      }
    }

    developer.log('SyncService initialized');
  }

  /// Get authorization headers
  Future<Map<String, String>> _getHeaders() async {
    final token = await StorageService().readData(StorageKey().token);
    if (token != null) {
      return {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
    }
    return {
      'Content-Type': 'application/json',
    };
  }

  /// Sync all pending operations
  Future<void> syncPendingOperations() async {
    if (_isSyncing) {
      developer.log('Sync already in progress');
      return;
    }

    if (!_connectivityService.isOnline) {
      developer.log('Cannot sync - offline');
      return;
    }

    _isSyncing = true;
    _updateStatus(SyncStatus.syncing);

    final queue = await _queueService.getQueue();
    if (queue.isEmpty) {
      _isSyncing = false;
      _updateStatus(SyncStatus.synced);
      return;
    }

    developer.log('Starting sync of ${queue.length} operations');
    int successCount = 0;
    int failCount = 0;

    for (final operation in queue) {
      try {
        final success = await _executeOperation(operation);
        if (success) {
          await _queueService.dequeue(operation.id);
          successCount++;
        } else {
          await _queueService.markRetry(operation.id);
          failCount++;
        }
      } catch (e) {
        developer.log('Sync error for ${operation.id}: $e');
        await _queueService.markRetry(operation.id);
        failCount++;
      }
    }

    developer.log('Sync complete: $successCount success, $failCount failed');

    _isSyncing = false;

    // Check remaining queue
    final remaining = await _queueService.pendingCount;
    if (remaining > 0) {
      _updateStatus(SyncStatus.pending);
    } else {
      _updateStatus(SyncStatus.synced);
    }
  }

  /// Execute a single pending operation
  Future<bool> _executeOperation(PendingOperation operation) async {
    final headers = await _getHeaders();
    final url = _apiUrl.baseUrl + operation.endpoint;

    developer.log('Syncing: ${operation.method} $url');

    try {
      Response response;
      switch (operation.method.toUpperCase()) {
        case 'POST':
          response = await _dio.post(
            url,
            data: operation.data,
            options: Options(headers: headers),
          );
          break;
        case 'PUT':
          response = await _dio.put(
            url,
            data: operation.data,
            options: Options(headers: headers),
          );
          break;
        case 'DELETE':
          response = await _dio.delete(
            url,
            options: Options(headers: headers),
          );
          break;
        default:
          developer.log('Unknown method: ${operation.method}');
          return false;
      }

      final statusCode = response.statusCode ?? 0;
      return statusCode >= 200 && statusCode < 300;
    } on DioException catch (e) {
      developer.log('DioException during sync: ${e.message}');
      // Don't retry on client errors (4xx)
      if (e.response?.statusCode != null &&
          e.response!.statusCode! >= 400 &&
          e.response!.statusCode! < 500) {
        // Remove from queue - server rejected it
        await _queueService.dequeue(operation.id);
        return true; // Consider handled
      }
      return false;
    }
  }

  void _updateStatus(SyncStatus status) {
    _currentStatus = status;
    _syncStatusController.add(status);
  }

  /// Dispose resources
  void dispose() {
    _connectivitySubscription?.cancel();
    _syncStatusController.close();
  }
}
