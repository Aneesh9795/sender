import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'api_service.dart';

class LocationService {
  static StreamSubscription<Position>? _positionStream;

  // Fetch current location
  static Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services are disabled.");
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permission denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied");
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  // Start tracking
  static Future<void> startTracking(Function(LatLng) updateMap) async {
    final position = await getCurrentLocation();

    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
      ),
    ).listen((position) async {
      final latLng = LatLng(position.latitude, position.longitude);
      updateMap(latLng);
      await ApiService.sendLocation(position.latitude, position.longitude);
      print("Location sent: ${position.latitude}, ${position.longitude}");
    });
  }

  // Stop tracking
  static Future<void> stopTracking() async {
    await _positionStream?.cancel();
  }
}
