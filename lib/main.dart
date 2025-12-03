import 'package:flutter/material.dart';
import 'package:lokatick_app/screens/splash_screen.dart';
import 'main_layout.dart';
import 'screens/auth/login_screen.dart';
import 'constants/app_colors.dart'; // Jangan lupa import ini

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LokaTick App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Mengatur Skema Warna Utama
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.deepRed, // Menggunakan Merah Tua sebagai bibit warna
          primary: AppColors.deepRed,
          secondary: AppColors.lightGreen, 
          surface: Colors.white, // Warna background card/sheet
        ),
        
        // Mengatur Default AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.deepRed, // Warna teks/icon di AppBar
          elevation: 0,
        ),
        
        // Mengatur Warna Background Scaffold (Layar)
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const SplashScreen(),
    );
  }
}