import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/location_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isTracking = false;
  GoogleMapController? _mapController;
  LatLng _currentLatLng = const LatLng(28.6139, 77.2090); // default Delhi

  @override
  void dispose() {
    LocationService.stopTracking();
    super.dispose();
  }

  void _updateMap(LatLng newLatLng) {
    setState(() {
      _currentLatLng = newLatLng;
    });
    _mapController?.animateCamera(CameraUpdate.newLatLng(newLatLng));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Location Tracker"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition:
              CameraPosition(target: _currentLatLng, zoom: 14),
              markers: {
                Marker(
                    markerId: const MarkerId("currentLocation"),
                    position: _currentLatLng)
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              onMapCreated: (controller) => _mapController = controller,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  isTracking ? "Tracking Started" : "Tracking Stopped",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (isTracking) {
                      await LocationService.stopTracking();
                    } else {
                      await LocationService.startTracking(_updateMap);
                    }
                    setState(() {
                      isTracking = !isTracking;
                    });
                  },
                  child: Text(isTracking ? "Stop Tracking" : "Start Tracking"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
