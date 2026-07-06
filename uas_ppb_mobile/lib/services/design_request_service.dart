import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/design_request_model.dart';
import 'session_manager.dart';

class ServiceOption {
  final int id;
  final String name;
  final num basePrice;

  ServiceOption({required this.id, required this.name, required this.basePrice});

  factory ServiceOption.fromJson(Map<String, dynamic> json) => ServiceOption(
        id: json['id'],
        name: json['name'],
        // base_price dari MySQL (kolom decimal) kadang dikirim sebagai teks,
        // jadi di-parse manual biar aman baik dikirim sebagai angka atau teks.
        basePrice: num.tryParse(json['base_price']?.toString() ?? '0') ?? 0,
      );
}

class DesignRequestService {
  static Future<Map<String, String>> _authHeaders() async {
    final token = await SessionManager.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<List<ServiceOption>> getServiceTypes() async {
    final response = await http.get(Uri.parse(ApiConstants.serviceTypes), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (response.statusCode == 200 && body['success'] == true) {
      return (body['data'] as List).map((e) => ServiceOption.fromJson(e)).toList();
    }
    throw Exception(body['message'] ?? 'Gagal mengambil daftar layanan.');
  }

  /// Client: daftar status pengerjaan pesanan milik akun yang sedang login.
  static Future<List<DesignRequestModel>> getMyRequests() async {
    final response = await http.get(Uri.parse(ApiConstants.myDesignRequests), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (response.statusCode == 200 && body['success'] == true) {
      return (body['data'] as List).map((e) => DesignRequestModel.fromJson(e)).toList();
    }
    throw Exception(body['message'] ?? 'Gagal mengambil status pengerjaan.');
  }

  /// Admin: semua request dari semua client.
  static Future<List<DesignRequestModel>> getAllRequests() async {
    final response = await http.get(Uri.parse(ApiConstants.allDesignRequests), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (response.statusCode == 200 && body['success'] == true) {
      return (body['data'] as List).map((e) => DesignRequestModel.fromJson(e)).toList();
    }
    throw Exception(body['message'] ?? 'Gagal mengambil data request.');
  }

  static Future<void> submitRequest({
    required int serviceTypeId,
    required String projectDescription,
    String? targetAudience,
    String? desiredFeatures,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.submitRequest),
      headers: await _authHeaders(),
      body: jsonEncode({
        'service_type_id': serviceTypeId,
        'project_description': projectDescription,
        'target_audience': targetAudience,
        'desired_features': desiredFeatures,
      }),
    );
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 201 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal mengirim request.');
    }
  }

  static Future<void> updateStatus(int id, String status) async {
    final response = await http.patch(
      Uri.parse(ApiConstants.updateRequestStatus(id)),
      headers: await _authHeaders(),
      body: jsonEncode({'status': status}),
    );
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 200 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal memperbarui status.');
    }
  }

  static Future<void> deleteRequest(int id) async {
    final response = await http.delete(Uri.parse(ApiConstants.deleteRequest(id)), headers: await _authHeaders());
    final body = jsonDecode(response.body);
    if (!(response.statusCode == 200 && body['success'] == true)) {
      throw Exception(body['message'] ?? 'Gagal menghapus request.');
    }
  }
}
