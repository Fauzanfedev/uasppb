import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // Import untuk kIsWeb
import 'dart:io'; // Import untuk Platform

import '../../constants/app_colors.dart';
import '../../main_layout.dart';
import '../../widgets/custom_text_field.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Fungsi untuk mendapatkan host API yang benar berdasarkan platform
  String getApiHost() {
    // kIsWeb akan bernilai true jika berjalan di browser (Chrome)
    if (kIsWeb) {
      return 'localhost';
    }

    // Jika berjalan di Android Emulator, gunakan 10.0.2.2 untuk mengakses Host PC.
    // Jika di iOS Simulator, gunakan localhost atau 127.0.0.1.
    // Jika di physical device, gunakan IP lokal Host PC Anda (misalnya: 192.168.1.5).
    if (Platform.isAndroid) {
      return '10.0.2.2'; // Umumnya untuk Android Emulator
    }

    // Default untuk platform lain (iOS Simulator, Desktop)
    return 'localhost';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            // --- BAGIAN ATAS (LOGO) ---
            const SizedBox(height: 10),
            Center(
              child: Image.asset(
                'assets/images/logo2.png',
                height: 100,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 5),

            // --- BAGIAN BAWAH (FORM MERAH) ---
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.deepRed,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // --- Header ---
                      const Text(
                        'Selamat Datang\nKembali!',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Ayo gabung dan temukan event yang kamu inginkan.',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromRGBO(161, 191, 119, 1),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // --- Form Input ---
                      CustomTextField(
                        controller: _emailController,
                        hintText: 'Email Address',
                        icon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: _passwordController,
                        hintText: 'Password',
                        icon: Icons.lock_outline,
                        isObscure: true,
                      ),

                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Lupa Password?',
                            style: TextStyle(color: AppColors.lightGreen),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // --- Tombol Login ---
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.lightPink,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 5,
                          ),
                          onPressed: () async {
                            // 1. Ambil teks
                            String email = _emailController.text;
                            String password = _passwordController.text;

                            // Cek validasi
                            if (email.isEmpty || password.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Email dan Password harus diisi!',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            // 2. Tentukan URL API menggunakan host yang benar
                            final host = getApiHost();
                            // Menggunakan path yang sama dengan yang di kode Anda
                            String url = "http://localhost/API_UAS/API_UAS/login.php";

                            try {
                              // 3. Kirim Data
                              var response = await http.post(
                                Uri.parse(url),
                                body: {"email": email, "password": password},
                              );

                              // 4. Cek Respon
                              if (response.statusCode == 200) {
                                var data = jsonDecode(response.body);

                                if (data['status'] == true) {
                                  final prefs =
                                      await SharedPreferences.getInstance();

                                  // Simpan data user
                                  await prefs.setBool('isLoggedIn', true);
                                  await prefs.setString('userEmail', email);

                                  String namaUser = "User Lokatick";
                                  if (data['data'] != null &&
                                      data['data']['name'] != null) {
                                    namaUser = data['data']['name'];
                                  }
                                  await prefs.setString('userName', namaUser);

                                  // Simpan ID USER
                                  if (data['data'] != null &&
                                      data['data']['id'] != null) {
                                    int uid =
                                        int.tryParse(
                                          data['data']['id'].toString(),
                                        ) ??
                                        0;
                                    await prefs.setInt('userId', uid);
                                  }

                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Login Berhasil!'),
                                      backgroundColor: AppColors.darkGreen,
                                    ),
                                  );

                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const MainLayout(),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        data['message'] ?? 'Login Gagal',
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              } else {
                                // Tampilkan pesan spesifik jika kode status bukan 200
                                throw Exception(
                                  'Gagal koneksi ke server. Status Code: ${response.statusCode}',
                                );
                              }
                            } catch (e) {
                              // Ini akan menangkap ClientException
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  // Tampilkan pesan error yang lebih informatif
                                  content: Text(
                                    'Error Koneksi: Pastikan Server PHP Anda Aktif dan URL sudah benar. Detail: $e',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Masuk',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      // --- Footer Register ---
                      const SizedBox(height: 30),
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          const Text('Belum punya akun? '),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RegisterScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Daftar',
                              style: TextStyle(
                                color: AppColors.lightPink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
