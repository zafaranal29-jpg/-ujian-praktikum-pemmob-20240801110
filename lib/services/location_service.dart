import 'package:geolocator/geolocator.dart';

import '../config/app_config.dart';

class LocationResult {
  const LocationResult({
    required this.latitude,
    required this.longitude,
    required this.isFallback,
  });

  final double latitude;
  final double longitude;

  /// True bila memakai koordinat kampus karena izin/layanan lokasi tidak tersedia.
  final bool isFallback;
}

/// Location Based Service (LBS) memakai package geolocator.
class LocationService {
  const LocationService();

  static const LocationResult campusFallback = LocationResult(
    latitude: AppConfig.campusLatitude,
    longitude: AppConfig.campusLongitude,
    isFallback: true,
  );

  Future<LocationResult> currentLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return campusFallback;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return campusFallback;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        isFallback: false,
      );
    } catch (_) {
      // Plugin tidak tersedia / timeout / izin ditolak -> koordinat kampus.
      return campusFallback;
    }
  }
}
