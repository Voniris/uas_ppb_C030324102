// File: lib/constants/api_constants.dart
class ApiConstants {
  // 10.0.2.2 adalah alamat localhost khusus jika kamu menjalankan aplikasi di Android Emulator
  // (Kalau kamu pakai HP asli lewat kabel data/Wi-Fi, ganti dengan IP laptopmu misal: 192.168.1.10)
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  static const String submitRequest = '$baseUrl/design-requests';
}