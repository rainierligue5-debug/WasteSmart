import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Change this to your local IP or deployed backend URL
  static const String baseUrl = 'http://192.168.1.32:3000';

  // Generic POST request
  static Future<Map<String, dynamic>?> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('POST $endpoint failed: ${response.body}');
      }
    } catch (e) {
      print('POST $endpoint error: $e');
    }
    return null;
  }

  // Generic GET request (for future use)
  static Future<Map<String, dynamic>?> get(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('GET $endpoint failed: ${response.body}');
      }
    } catch (e) {
      print('GET $endpoint error: $e');
    }
    return null;
  }

  // Create Pickup Request
  static Future<Map<String, dynamic>?> createPickup(
    Map<String, dynamic> body,
  ) async {
    return post('pickup/request', body);
  }
}
