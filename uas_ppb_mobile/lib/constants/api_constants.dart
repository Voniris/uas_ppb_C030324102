// File: lib/constants/api_constants.dart
class ApiConstants {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Auth
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';
  static const String me = '$baseUrl/me';

  // Layanan
  static const String serviceTypes = '$baseUrl/service-types';

  // Client
  static const String myDesignRequests = '$baseUrl/my-design-requests';
  static const String submitRequest = '$baseUrl/design-requests';

  // Admin - kelola request
  static const String allDesignRequests = '$baseUrl/design-requests';
  static String updateRequestStatus(int id) => '$baseUrl/design-requests/$id/status';
  static String deleteRequest(int id) => '$baseUrl/design-requests/$id';

  // Admin - kelola client
  static const String clients = '$baseUrl/clients';
  static String clientDetail(int id) => '$baseUrl/clients/$id';
}
