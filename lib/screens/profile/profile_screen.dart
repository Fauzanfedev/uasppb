import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Wajib import ini
import '../auth/login_screen.dart'; // Pastikan path ini sesuai dengan file login kamu

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Warna merah khas tombol logout
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                // 1. Inisialisasi SharedPreferences
                final prefs = await SharedPreferences.getInstance();
                
                // 2. Hapus Semua Data Sesi (Login, Nama, dll)
                await prefs.clear();

                // 3. Cek apakah layar masih aktif sebelum pindah (mencegah error)
                if (!context.mounted) return;

                // 4. Pindah ke Login & Hapus semua halaman sebelumnya (Back stack)
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false, // false artinya: tidak boleh balik ke halaman sebelumnya
                );
              },
              child: const Text(
                'Keluar Aplikasi',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}