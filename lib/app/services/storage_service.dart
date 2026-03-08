import 'dart:convert';
import 'package:TradeZentrum/app/services/secure_storage_instance.dart';

class StorageService {
  final _secureStorage = secureStorage;

  // Write data with secure handling for all keys
  Future<void> writeData(String key, dynamic value) async {
    if (value == null) {
      await _secureStorage.delete(key: key);
    } else if (value is String) {
      await _secureStorage.write(key: key, value: value);
    } else if (value is Map || value is List) {
      // Encode Maps and Lists as JSON strings
      await _secureStorage.write(key: key, value: jsonEncode(value));
    } else {
      await _secureStorage.write(key: key, value: value.toString());
    }
  }

  // Read data from secure storage
  // Returns String for simple values, or decoded Map/List for JSON data
  Future<dynamic> readData(String key) async {
    final value = await _secureStorage.read(key: key);
    if (value == null) return null;

    // Try to decode as JSON (for Maps/Lists)
    try {
      final decoded = jsonDecode(value);
      if (decoded is Map || decoded is List) {
        return decoded;
      }
    } catch (_) {
      // Not JSON, return as string
    }
    return value;
  }

  // Clear all stored data
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
  }

  // Delete specific key
  Future<void> delete(String key) async {
    await _secureStorage.delete(key: key);
  }
}
