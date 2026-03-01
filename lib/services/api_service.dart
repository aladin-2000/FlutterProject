import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String _tokenKey = 'auth_token';

  // ---------- Token helpers ----------
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  // ---------- Auth headers ----------
  static Future<Map<String, String>> get authHeaders async {
    final token = await getToken();
    return {
      HttpHeaders.contentTypeHeader: 'application/json',
      if (token != null) HttpHeaders.authorizationHeader: 'Bearer $token',
    };
  }

  static Map<String, String> get jsonHeaders => {
    HttpHeaders.contentTypeHeader: 'application/json',
  };

  // ---------- Response helper ----------
  static dynamic handleResponse(http.Response response) {
    final body = utf8.decode(response.bodyBytes);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body.isEmpty) return null;
      return json.decode(body);
    }
    String message = 'An error occurred';
    try {
      final data = json.decode(body);
      message = data['message'] ?? data['error'] ?? message;
    } catch (_) {}
    throw ApiException(message, response.statusCode);
  }

  // ---------- Generic requests ----------
  static Future<dynamic> get(String url) async {
    final headers = await authHeaders;
    final response = await http.get(Uri.parse(url), headers: headers);
    return handleResponse(response);
  }

  static Future<dynamic> post(
    String url,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    final headers = auth ? await authHeaders : jsonHeaders;
    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: json.encode(body),
    );
    return handleResponse(response);
  }

  static Future<dynamic> put(String url, Map<String, dynamic> body) async {
    final headers = await authHeaders;
    final response = await http.put(
      Uri.parse(url),
      headers: headers,
      body: json.encode(body),
    );
    return handleResponse(response);
  }

  static Future<dynamic> patch(String url, Map<String, dynamic> body) async {
    final headers = await authHeaders;
    final response = await http.patch(
      Uri.parse(url),
      headers: headers,
      body: json.encode(body),
    );
    return handleResponse(response);
  }

  static Future<dynamic> delete(String url) async {
    final headers = await authHeaders;
    final response = await http.delete(Uri.parse(url), headers: headers);
    return handleResponse(response);
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;
  ApiException(this.message, this.statusCode);

  @override
  String toString() => message;
}
