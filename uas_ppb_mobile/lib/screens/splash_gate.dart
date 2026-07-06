import 'package:flutter/material.dart';
import '../services/session_manager.dart';
import '../theme/app_colors.dart';
import 'login_page.dart';
import 'main_navigation.dart';
import 'admin/admin_navigation.dart';

/// Layar pembuka: cek apakah ada sesi login tersimpan di HP.
/// Kalau ada -> langsung masuk ke dashboard sesuai role.
/// Kalau tidak -> ke halaman Login.
class SplashGate extends StatefulWidget {
  const SplashGate({super.key});

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final user = await SessionManager.getUser();
    final token = await SessionManager.getToken();
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    if (user != null && token != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => user.isAdmin
              ? AdminNavigationScreen(admin: user)
              : MainNavigationScreen(user: user),
        ),
      );
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundColor: Colors.white,
                child: Icon(Icons.web, size: 50, color: AppColors.primaryDark),
              ),
              const SizedBox(height: 20),
              const Text(
                'WebCraft Studio',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 24),
              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
