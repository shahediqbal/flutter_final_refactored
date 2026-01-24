import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../errors/exceptions.dart';
import '../logger/app_logger.dart';

/// Location stream provider
final locationStreamProvider = StreamProvider<Position>((ref) async* {
  final locationService = LocationService();
  await for (final position in locationService.getLocationStream()) {
    yield position;
  }
});

/// Current location provider
final currentLocationProvider = FutureProvider<Position>((ref) async {
  final locationService = LocationService();
  return locationService.getCurrentLocation();
});

/// Location permission provider
final locationPermissionProvider = FutureProvider<bool>((ref) async {
  final locationService = LocationService();
  return locationService.checkPermission();
});

class LocationService {
  /// Check location permission
  Future<bool> checkPermission() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (e) {
      AppLogger.error('Error checking location permission', error: e);
      throw LocationException('Failed to check location permission');
    }
  }

  /// Request location permission
  Future<bool> requestPermission() async {
    try {
      final permission = await Geolocator.requestPermission();
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (e) {
      AppLogger.error('Error requesting location permission', error: e);
      throw LocationException('Failed to request location permission');
    }
  }

  /// Get current location
  Future<Position> getCurrentLocation() async {
    try {
      final hasPermission = await checkPermission();
      if (!hasPermission) {
        throw LocationException('Location permission not granted');
      }

      final isLocationServiceEnabled =
          await Geolocator.isLocationServiceEnabled();
      if (!isLocationServiceEnabled) {
        throw LocationException('Location service is disabled');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 0,
        ),
      );

      AppLogger.info(
        'Current location: ${position.latitude}, ${position.longitude}',
      );

      return position;
    } on LocationException {
      rethrow;
    } catch (e) {
      AppLogger.error('Error getting current location', error: e);
      throw LocationException('Failed to get current location');
    }
  }

  /// Get location updates as stream
  Stream<Position> getLocationStream({
    LocationAccuracy accuracy = LocationAccuracy.high,
    int distanceFilter = 10,
  }) {
    return Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: accuracy,
        distanceFilter: distanceFilter,
      ),
    );
  }

  /// Calculate distance between two points
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }
}
