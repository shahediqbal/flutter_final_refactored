import 'dart:convert';

/// Represents a pending API operation to be synced when online
class PendingOperation {
  final String id;
  final String endpoint;
  final String method; // 'POST', 'PUT', 'DELETE'
  final Map<String, dynamic>? data;
  final DateTime createdAt;
  final int retryCount;
  final String? description; // Human-readable description for UI

  PendingOperation({
    required this.id,
    required this.endpoint,
    required this.method,
    this.data,
    required this.createdAt,
    this.retryCount = 0,
    this.description,
  });

  /// Create a copy with incremented retry count
  PendingOperation copyWithRetry() {
    return PendingOperation(
      id: id,
      endpoint: endpoint,
      method: method,
      data: data,
      createdAt: createdAt,
      retryCount: retryCount + 1,
      description: description,
    );
  }

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'endpoint': endpoint,
      'method': method,
      'data': data,
      'createdAt': createdAt.toIso8601String(),
      'retryCount': retryCount,
      'description': description,
    };
  }

  /// Create from JSON
  factory PendingOperation.fromJson(Map<String, dynamic> json) {
    return PendingOperation(
      id: json['id'] as String,
      endpoint: json['endpoint'] as String,
      method: json['method'] as String,
      data: json['data'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      retryCount: json['retryCount'] as int? ?? 0,
      description: json['description'] as String?,
    );
  }

  /// Serialize list of operations
  static String encodeList(List<PendingOperation> operations) {
    return jsonEncode(operations.map((op) => op.toJson()).toList());
  }

  /// Deserialize list of operations
  static List<PendingOperation> decodeList(String jsonString) {
    if (jsonString.isEmpty) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList
        .map((json) => PendingOperation.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  String toString() {
    return 'PendingOperation(id: $id, endpoint: $endpoint, method: $method, retries: $retryCount)';
  }
}
