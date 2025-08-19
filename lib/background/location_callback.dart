import 'package:workmanager/workmanager.dart';
import '../services/location_service.dart';
import '../services/api_service.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      final position = await LocationService.getCurrentLocation();
      await ApiService.sendLocation(position.latitude, position.longitude);
      print("Background location sent: ${position.latitude}, ${position.longitude}");
    } catch (e) {
      print("Error in background task: $e");
    }
    return Future.value(true);
  });
}
