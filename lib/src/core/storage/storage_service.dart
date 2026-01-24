import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Storage service provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

/// Unified storage service
class StorageService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  late final SharedPreferences _prefs;

  /// Initialize storage
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // === Secure Storage Methods ===

  /// Save secure value (encrypted)
  Future<void> saveSecure(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  /// Read secure value
  Future<String?> readSecure(String key) async {
    return await _secureStorage.read(key: key);
  }

  /// Delete secure value
  Future<void> deleteSecure(String key) async {
    await _secureStorage.delete(key: key);
  }

  /// Clear all secure storage
  Future<void> clearSecure() async {
    await _secureStorage.deleteAll();
  }

  // === Regular Storage Methods ===

  /// Save string value
  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  /// Read string value
  String? readString(String key) {
    return _prefs.getString(key);
  }

  /// Save integer value
  Future<void> saveInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  /// Read integer value
  int? readInt(String key) {
    return _prefs.getInt(key);
  }

  /// Save boolean value
  Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  /// Read boolean value
  bool? readBool(String key) {
    return _prefs.getBool(key);
  }

  /// Save double value
  Future<void> saveDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  /// Read double value
  double? readDouble(String key) {
    return _prefs.getDouble(key);
  }

  /// Save list of strings
  Future<void> saveList(String key, List<String> value) async {
    await _prefs.setStringList(key, value);
  }

  /// Read list of strings
  List<String>? readList(String key) {
    return _prefs.getStringList(key);
  }

  /// Save JSON (as string)
  Future<void> saveJson(String key, String jsonString) async {
    await _prefs.setString(key, jsonString);
  }

  /// Read JSON (as string)
  String? readJson(String key) {
    return _prefs.getString(key);
  }

  /// Delete value
  Future<void> delete(String key) async {
    await _prefs.remove(key);
  }

  /// Check if key exists
  bool containsKey(String key) {
    return _prefs.containsKey(key);
  }

  /// Clear all storage
  Future<void> clear() async {
    await _prefs.clear();
  }

  /// Get all keys
  Set<String> getAllKeys() {
    return _prefs.getKeys();
  }
}
