import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'config.dart';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({http.Client? client, FlutterSecureStorage? storage})
      : _http = client ?? http.Client(),
        _storage = storage ?? const FlutterSecureStorage();

  static const _tokenKey = 'auth_token';
  final http.Client _http;
  final FlutterSecureStorage _storage;

  Future<String?> get token => _storage.read(key: _tokenKey);

  Future<Map<String, dynamic>> login(String email, String password) =>
      _auth('login', {'email': email, 'password': password});

  Future<Map<String, dynamic>> register(String fullName, String email, String password) =>
      _auth('register', {'fullName': fullName, 'email': email, 'password': password});

  Future<Map<String, dynamic>> me() async {
    final t = await token;
    final res = await _http.get(
      Uri.parse('$apiBaseUrl/users/me'),
      headers: {'Authorization': 'Bearer $t'},
    );
    return _decode(res);
  }

  Future<void> logout() => _storage.delete(key: _tokenKey);

  Future<Map<String, dynamic>> _auth(String path, Map<String, String> body) async {
    final res = await _http.post(
      Uri.parse('$apiBaseUrl/auth/$path'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    final data = _decode(res);
    await _storage.write(key: _tokenKey, value: data['accessToken'] as String);
    return data['user'] as Map<String, dynamic>;
  }

  Map<String, dynamic> _decode(http.Response res) {
    final data = res.body.isEmpty ? <String, dynamic>{} : jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode >= 400) {
      final msg = data['message'];
      throw ApiException(msg is List ? msg.join('\n') : (msg?.toString() ?? 'Request failed (${res.statusCode})'));
    }
    return data;
  }
}
