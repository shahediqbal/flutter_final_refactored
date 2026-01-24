import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/task.dart';

class TaskCacheService {
  static const String _cacheKey = 'tasks_cache';
  static const String _syncTimeKey = 'tasks_sync_time';

  // Cache tasks locally
  static Future<void> cacheTasks(List<Task> tasks) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksJson = tasks.map((t) => t.toJson()).toList();
      await prefs.setString(_cacheKey, jsonEncode(tasksJson));
      await prefs.setInt(_syncTimeKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      print('Error caching tasks: $e');
    }
  }

  // Get cached tasks
  static Future<List<Task>> getCachedTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksJson = prefs.getString(_cacheKey);
      if (tasksJson == null) return [];

      final List<dynamic> jsonList = jsonDecode(tasksJson);
      return jsonList
          .map((json) => Task.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error retrieving cached tasks: $e');
      return [];
    }
  }

  // Check if cache is fresh (less than 5 minutes old)
  static Future<bool> isCacheFresh(
      {Duration duration = const Duration(minutes: 5)}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final syncTime = prefs.getInt(_syncTimeKey);
      if (syncTime == null) return false;

      final difference = DateTime.now().millisecondsSinceEpoch - syncTime;
      return difference < duration.inMilliseconds;
    } catch (e) {
      return false;
    }
  }

  // Clear cache
  static Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cacheKey);
      await prefs.remove(_syncTimeKey);
    } catch (e) {
      print('Error clearing cache: $e');
    }
  }
}
