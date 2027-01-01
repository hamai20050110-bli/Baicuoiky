import 'package:dio/dio.dart';

class LoginService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  String? _token;
  Map<String, dynamic>? _profile;

  String? get token => _token;
  Map<String, dynamic>? get profile => _profile;

  Future<bool> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username.trim(),
          'password': password,
          'expiresInMins': 30,
        },
      );

      final data = Map<String, dynamic>.from(response.data);
      _token = (data['accessToken'] ?? data['token'])?.toString();

      if (_token == null || _token!.isEmpty) return false;

      final userResponse = await _dio.get(
        '/auth/me',
        options: Options(
          headers: {'Authorization': 'Bearer $_token'},
        ),
      );

      _profile = Map<String, dynamic>.from(userResponse.data);
      return true;
    } catch (e) {
      _token = null;
      _profile = null;
      return false;
    }
  }

  void logout() {
    _token = null;
    _profile = null;
  }
}