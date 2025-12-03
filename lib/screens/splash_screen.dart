import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/login_screen.dart';
import '../../main_layout.dart';
import '../../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    // 1. Tunggu sebentar biar logonya kelihatan (estetika)
    await Future.delayed(const Duration(seconds: 3));

    // 2. Cek apakah ada data user yang tersimpan
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (!mounted) return;

    if (isLoggedIn) {
      // Kalau Sudah Login -> Langsung ke Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainLayout()),
      );
    } else {
      // Kalau Belum -> Ke Halaman Login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white, // Warna background putih
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             // Ganti Icon ini dengan Logo aplikasimu nanti
            Image.asset('assets/images/logo1.png', // Sesuaikan nama file kamu
              width: 350, // Atur ukuran (bisa 150, 200, terserah)
              height: 350,
            ),
            const SizedBox(height: 20),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}