import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // Use 10.0.2.2 for Android Emulator, localhost for iOS/Web
  // In a real app, this would be an environment variable
  static const String baseUrl = 'http://10.0.2.2:3000'; 

  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/user-login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['accessToken'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('accessToken', data['accessToken']);
        return {'success': true, 'token': data['accessToken']};
      } else {
        return {'success': false, 'error': data['error'] ?? 'Login failed'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Connection error: $e'};
    }
  }

  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/create-customer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'firstName': firstName,
          'lastName': lastName,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {'success': true, 'data': data};
      } else {
        return {'success': false, 'error': data['error'] ?? 'Registration failed'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Connection error: $e'};
    }
  }

  static Future<Map<String, dynamic>> refreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentToken = prefs.getString('accessToken');
      if (currentToken == null) return {'success': false, 'error': 'No token found'};

      final response = await http.post(
        Uri.parse('$baseUrl/renew-token'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'accessToken': currentToken,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['accessToken'] != null) {
        await prefs.setString('accessToken', data['accessToken']);
        return {'success': true, 'token': data['accessToken']};
      } else {
        return {'success': false, 'error': data['error'] ?? 'Token renewal failed'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Connection error: $e'};
    }
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  }

  static Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentToken = prefs.getString('accessToken');
      
      if (currentToken != null) {
        // Notify backend to invalidate the token
        await http.post(
          Uri.parse('$baseUrl/user-logout'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'accessToken': currentToken}),
        );
      }
      
      // Clear local storage regardless of backend success
      await prefs.remove('accessToken');
    } catch (e) {
      // Still clear local storage if connection fails
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('accessToken');
    }
  }

  static Future<void> setSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
  }

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('seenOnboarding') ?? false;
  }
}


