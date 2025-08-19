import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiUrl = "https://yourserver.com/location";

  static Future<void> sendLocation(double lat, double lng) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "latitude": lat,
          "longitude": lng,
          "timestamp": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode != 200) {
        print("Failed to send location: ${response.statusCode}");
      }
    } catch (e) {
      print("Error sending location: $e");
    }
  }
}
