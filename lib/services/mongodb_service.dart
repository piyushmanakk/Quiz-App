import 'dart:convert';
import 'dart:developer' as dev;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class MongoService {
  static const String _configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );

  static String get baseUrl {
    String url = _configuredBaseUrl.isNotEmpty 
        ? _configuredBaseUrl 
        : 'https://quiz-app-1-ka2i.onrender.com';
    
    // REMOVE PORT 5001 - Render does not use it!
    return url.replaceAll(':5001', '');
  }




  static Future<void> connect() async {}

  static Future<List<Map<String, dynamic>>> getResources() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/resources'));
      if (response.statusCode != 200) {
        dev.log(
          'Error fetching resources: ${response.statusCode} ${response.body}',
        );
        return [];
      }

      final decoded = json.decode(response.body);
      if (decoded is! List) {
        dev.log('Unexpected resources payload: $decoded');
        return [];
      }

      return decoded
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    } catch (e) {
      dev.log('Error fetching resources: $e');
      return [];
    }
  }

  // Returns null on success, or the error message string on failure.
  static Future<String?> signupUser(Map<String, dynamic> userData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/signup'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(userData),
      );

      dev.log('Signup response: ${response.statusCode} ${response.body}');

      if (response.statusCode == 201) return null; // success

      // Try to extract the server's own message
      try {
        final decoded = json.decode(response.body);
        if (decoded is Map && decoded['message'] != null) {
          return decoded['message'].toString();
        }
      } catch (_) {}

      // Fallback based on status code
      if (response.statusCode == 409) return 'Username already taken.';
      if (response.statusCode == 400) return 'Missing required fields.';
      return 'Server error (${response.statusCode}). Please try again.';
    } catch (e) {
      dev.log('Signup error: $e');
      return 'Cannot connect to server. Is the backend running?';
    }
  }

  static Future<Map<String, dynamic>?> loginUser(
    String username,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode != 200) {
        return null;
      }

      final decoded = json.decode(response.body);
      if (decoded is! Map) {
        dev.log('Unexpected login payload: $decoded');
        return null;
      }

      return Map<String, dynamic>.from(decoded);
    } catch (e) {
      dev.log('Login error: $e');
      return null;
    }
  }

  static Future<void> close() async {}
}
