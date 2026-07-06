import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/user_model.dart';
import 'session_manager.dart';

class ClientService {
  static Future<Map<String, String>> _authHeaders() async {
    final token = await SessionManager.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<List<AppUser>> getClients() async {
    final response = await http.get(Uri.parse(ApiConstants.clients), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (response.statusCode == 200 && body['success'] == true) {
      return (body['data'] as List).map((e) => AppUser.fromJson(e)).toList();
    }
    throw Exception(body['message'] ?? 'Gagal mengambil data client.');
  }

  static Future<void> createClient({
    required String firstName,
    String? lastName,
    String? companyName,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.clients),
      headers: await _authHeaders(),
      body: jsonEncode({
        'first_name': firstName,
        'last_name': lastName,
        'company_name': companyName,
        'email': email,
        'password': password,
      }),
    );
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 201 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal menambahkan client.');
    }
  }

  static Future<void> updateClient({
    required int id,
    required String firstName,
    String? lastName,
    String? companyName,
    required String email,
    String? password,
  }) async {
    final response = await http.put(
      Uri.parse(ApiConstants.clientDetail(id)),
      headers: await _authHeaders(),
      body: jsonEncode({
        'first_name': firstName,
        'last_name': lastName,
        'company_name': companyName,
        'email': email,
        if (password != null && password.isNotEmpty) 'password': password,
      }),
    );
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 200 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal memperbarui client.');
    }
  }

  static Future<void> deleteClient(int id) async {
    final response = await http.delete(Uri.parse(ApiConstants.clientDetail(id)), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 200 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal menghapus client.');
    }
  }
}
