import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. BACKGROUND JADI MERAH (Warna Logo Area)
      backgroundColor: AppColors.white,
      
      body: SafeArea(
        child: Column(
          children: [
            // --- BAGIAN ATAS (LOGO) ---
            const SizedBox(height: 10),
            Center(
              child: Image.asset(
                'assets/images/logo2.png', 
                height: 100, // Ukuran logo disesuaikan (80) biar tidak terlalu besar
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 5), // Jarak antara logo dan kotak putih

            // --- BAGIAN BAWAH (FORM PUTIH) ---
            // Kita pakai Expanded agar kotak putih mengisi sisa layar ke bawah
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.deepRed, // Warna background form jadi Putih
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30), // Sudut Tumpul Kiri Atas
                    topRight: Radius.circular(30), // Sudut Tumpul Kanan Atas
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
                          fontSize: 28, // Ukuran font sedikit dikecilkan agar proporsional
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Ayo gabung dan temukan event yang kamu inginkan.',
                        style: TextStyle(fontSize: 16, color: const Color.fromRGBO(161, 191, 119, 1)),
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
                          child: const Text('Lupa Password?', style: TextStyle(color: AppColors.lightGreen)),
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
                                const SnackBar(content: Text('Email dan Password harus diisi!'), backgroundColor: Colors.red),
                              );
                              return;
                            }

                            // 2. Tentukan URL API
                            // String url = "http://10.0.2.2/event_api/login.php"; // Emulator
                            String url = "http://localhost/API_UAS/API_UAS/login.php"; // Chrome

                            try {
                              // 3. Kirim Data
                              var response = await http.post(
                                Uri.parse(url),
                                body: {
                                  "email": email,
                                  "password": password,
                                },
                              );

                              // 4. Cek Respon
                              if (response.statusCode == 200) {
                                var data = jsonDecode(response.body);

                                if (data['status'] == true) {
                                    final prefs = await SharedPreferences.getInstance();

                                    // 1. Simpan Status Login
                                    await prefs.setBool('isLoggedIn', true);

                                    // 2. Simpan Email
                                    await prefs.setString('userEmail', email);

                                    // 3. Simpan Nama
                                    String namaUser = "User Lokatick";
                                    if (data['data'] != null && data['data']['name'] != null) {
                                        namaUser = data['data']['name'];
                                    }
                                    await prefs.setString('userName', namaUser);

                                    // --- 4. TAMBAHAN PENTING: SIMPAN ID USER (Buat Edit Profile) ---
                                    // Cek apakah server mengirim data 'id'
                                    if (data['data'] != null && data['data']['id'] != null) {
                                        // Kita ubah jadi int biar aman, lalu simpan
                                        int uid = int.tryParse(data['data']['id'].toString()) ?? 0;
                                        await prefs.setInt('userId', uid);
                                    }
                                    // ---------------------------------------------------------------

                                    if (!mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Login Berhasil!'), backgroundColor: AppColors.darkGreen),
                                    );

                                    Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(builder: (context) => const MainLayout()),
                                    );
                                }else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(data['message'] ?? 'Login Gagal'), backgroundColor: Colors.red),
                                  );
                                }
                              } else {
                                throw Exception('Gagal koneksi ke server');
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
                              );
                            }
                          },
                          child: const Text(
                            'Masuk',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                                MaterialPageRoute(builder: (context) => const RegisterScreen()),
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
                      const SizedBox(height: 20), // Tambahan jarak bawah biar enak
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