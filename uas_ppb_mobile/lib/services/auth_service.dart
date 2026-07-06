import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/user_model.dart';
import 'session_manager.dart';

class AuthResult {
  final bool success;
  final String message;
  final AppUser? user;

  AuthResult({required this.success, required this.message, this.user});
}

class AuthService {
  static Future<AuthResult> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.login),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200 && body['success'] == true) {
        final token = body['data']['token'] as String;
        final user = AppUser.fromJson(body['data']['user']);
        await SessionManager.save(token, user);
        return AuthResult(success: true, message: body['message'] ?? 'Login berhasil.', user: user);
      }

      return AuthResult(success: false, message: body['message'] ?? 'Email atau password salah.');
    } catch (e) {
      return AuthResult(success: false, message: 'Tidak bisa terhubung ke server. Pastikan backend Laravel sedang berjalan.\n($e)');
    }
  }

  static Future<void> logout() async {
    final token = await SessionManager.getToken();
    if (token != null) {
      try {
        await http.post(
          Uri.parse(ApiConstants.logout),
          headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
        );
      } catch (_) {
        // Tetap hapus sesi lokal walaupun request ke server gagal (mis. offline).
      }
    }
    await SessionManager.clear();
  }
}
