import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.deepRed,
        foregroundColor: AppColors.white,
        title: const Text('Tentang Aplikasi'),
        centerTitle: true,
      ),
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // ===================== LOGO =====================
            Center(
              child: SizedBox(
                width: 150,
                child: Image.asset(
                  'assets/images/lokatick_logo.png', // Ganti jadi logomu
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===================== NAMA APLIKASI =====================
            const Text(
              "LokaTick",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "Versi 1.0.0",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // ===================== NARASI UTAMA =====================
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.lightPink.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                "LokaTick adalah aplikasi pemesanan tiket event yang dirancang untuk "
                "memberikan pengalaman mudah, cepat, dan aman dalam menemukan serta "
                "menghadiri berbagai acara menarik. Mulai dari konser, seminar, workshop, "
                "festival, hingga event komunitas, semua bisa diakses dalam satu aplikasi.\n\n"

                "Dengan antarmuka yang sederhana dan teknologi transaksi yang aman, pengguna "
                "dapat memesan tiket secara instan, menerima tiket digital langsung di aplikasi, "
                "serta melakukan check-in lebih cepat melalui QR Code.\n\n"

                "LokaTick juga menghadirkan rekomendasi event yang sesuai minat pengguna, "
                "notifikasi update acara, serta fitur pengelolaan event bagi penyelenggara.\n\n"

                "Aplikasi ini dikembangkan sebagai solusi modern untuk menciptakan pengalaman "
                "event yang lebih terorganisir, menyenangkan, dan bebas hambatan.",
                
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Dibuat dengan ❤️ oleh Tim LokaTick",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
