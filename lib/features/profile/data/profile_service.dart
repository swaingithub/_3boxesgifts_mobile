import 'dart:convert';
import 'package:http/http.dart' as http;

class ProfileService {
  static const String baseUrl = 'http://10.0.2.2:3000'; // Adjust for your environment

  static Future<Map<String, dynamic>?> getProfile(String token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/get-customer-details'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'accessToken': token}),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('Profile error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Connection error fetching profile: $e');
      return null;
    }
  }

  static Future<List<dynamic>> getOrders(String token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/get-customer-orders'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'accessToken': token}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['orders'] ?? [];
      }
      return [];
    } catch (e) {
      print('Connection error fetching orders: $e');
      return [];
    }
  }
}
