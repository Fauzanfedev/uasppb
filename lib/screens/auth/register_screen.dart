import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../constants/app_colors.dart';
import '../../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  // Fungsi Register
  Future<void> _register() async {
    String name = _nameController.text;
    String email = _emailController.text;
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;
    String phone = _phoneController.text;

    // 1. Validasi Input Dasar
    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom harus diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 2. Cek Password Match
    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password dan Konfirmasi tidak sama!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 3. Tentukan URL (Sesuaikan kayak Login tadi)
    // Ganti localhost dengan 10.0.2.2 jika pakai Emulator
    String url = "http://localhost/API_UAS/register.php";

    try {
      var response = await http.post(
        Uri.parse(url),
        body: {
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
          // Biasanya API register butuh 'name', 'email', 'password'.
          // Cek codingan temanmu butuh 'phone' atau tidak.
        },
      );

      print("STATUS CODE: " + response.statusCode.toString());
      print("JAWABAN SERVER: " + response.body);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['status'] == true) {
          // SUKSES DAFTAR
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registrasi Berhasil! Silakan Login.'),
              backgroundColor: AppColors.darkGreen,
            ),
          );

          // Balik ke Login Screen
          Navigator.pop(context);
        } else {
          // GAGAL (Misal email sudah terpakai)
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(data['message'] ?? 'Registrasi Gagal'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        throw Exception('Gagal koneksi ke server');
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                // Bungkus Center biar rapi di tengah
                child: Image.asset(
                  'assets/images/logo2.png',
                  height: 100, // Ukuran di login agak kecil aja biar manis
                ),
              ),
              const SizedBox(height: 5),

              const Text(
                'Buat Akun Baru',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepRed,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Daftar sekarang dan temukan event menarik!',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),

              // Form
              CustomTextField(
                controller: _nameController,
                hintText: 'Nama Lengkap',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _emailController,
                hintText: 'Email',
                icon: Icons.email_outlined,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _phoneController,
                hintText: 'Nomor Telepon',
                icon: Icons.phone_android_outlined,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _passwordController,
                hintText: 'Kata Sandi',
                icon: Icons.lock_outline,
                isObscure: true,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _confirmPasswordController,
                hintText: 'Konfirmasi Kata Sandi',
                icon: Icons.lock_outline,
                isObscure: true,
              ),

              const SizedBox(height: 20),

              // Tombol Register
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors
                        .deepRed, // Pembeda: Tombol Register pakai hijau
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Logika Register disini
                    _register(); // pangil register Balik ke Login setelah daftar
                  },
                  child: const Text(
                    'Daftar Akun',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
