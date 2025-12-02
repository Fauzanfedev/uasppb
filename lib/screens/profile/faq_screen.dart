import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.deepRed,
        foregroundColor: Colors.white,
        title: const Text("FAQ"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          SizedBox(height: 12),

          // HEADER ICON
          _Header(),

          SizedBox(height: 25),

          // ITEMS
          _AnimatedFaqItem(
            question: "Apa itu LokaTick?",
            answer:
                "LokaTick adalah aplikasi pemesanan tiket event yang memudahkan "
                "pengguna dalam mencari, membeli, dan mengelola tiket secara online "
                "untuk berbagai jenis acara.",
          ),
          _AnimatedFaqItem(
            question: "Bagaimana cara memesan tiket?",
            answer:
                "Pilih event yang ingin kamu ikuti, pilih kategori tiket, lalu lakukan pembayaran. "
                "Setelah pembayaran berhasil, tiket digital otomatis masuk ke halaman akunmu.",
          ),
          _AnimatedFaqItem(
            question: "Metode pembayaran apa saja yang tersedia?",
            answer:
                "LokaTick mendukung berbagai metode pembayaran seperti e-wallet, transfer bank, "
                "kartu kredit, dan pembayaran virtual account.",
          ),
          _AnimatedFaqItem(
            question: "Di mana saya bisa melihat tiket yang sudah dibeli?",
            answer:
                "Semua tiket yang sudah kamu pesan dapat ditemukan di halaman 'Riwayat Pembelian'.",
          ),
          _AnimatedFaqItem(
            question: "Apakah bisa refund atau membatalkan tiket?",
            answer:
                "Kebijakan refund ditentukan penyelenggara event. Jika event mendukung refund, "
                "kamu bisa mengajukan melalui detail tiket atau kontak support.",
          ),
          _AnimatedFaqItem(
            question: "Bisakah tiket dipindah tangan?",
            answer:
                "Sebagian event mengizinkan transfer tiket, namun sebagian tidak. "
                "Silakan cek ketentuan di halaman detail event.",
          ),
          _AnimatedFaqItem(
            question: "Bagaimana cara menghubungi layanan pelanggan?",
            answer:
                "Kamu dapat menghubungi tim support melalui menu Bantuan atau pusat kontak event.",
          ),

          SizedBox(height: 30),
        ],
      ),
    );
  }
}


// ===================== HEADER =====================
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            color: AppColors.lightPink.withOpacity(0.4),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.question_answer,
            color: AppColors.deepRed,
            size: 40,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          "Pusat Bantuan",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.deepRed,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "Temukan jawaban atas pertanyaanmu dengan cepat.",
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
          textAlign: TextAlign.center,
        )
      ],
    );
  }
}



// ===================== ITEM ANIMATED =====================
class _AnimatedFaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const _AnimatedFaqItem({
    required this.question,
    required this.answer,
    super.key,
  });

  @override
  State<_AnimatedFaqItem> createState() => _AnimatedFaqItemState();
}

class _AnimatedFaqItemState extends State<_AnimatedFaqItem>
    with SingleTickerProviderStateMixin {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 230),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: expanded
              ? AppColors.deepRed.withOpacity(0.4)
              : Colors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),

      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false,
          onExpansionChanged: (value) {
            setState(() => expanded = value);
          },

          tilePadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding:
              const EdgeInsets.fromLTRB(18, 0, 18, 16),

          // ICON ANIMATION
          trailing: AnimatedRotation(
            duration: const Duration(milliseconds: 200),
            turns: expanded ? 0.25 : 0,
            child: const Icon(
              Icons.arrow_right,
              color: AppColors.deepRed,
              size: 28,
            ),
          ),

          title: Text(
            widget.question,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: expanded ? AppColors.deepRed : Colors.black87,
            ),
          ),

          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                width: 6,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.deepRed.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.answer,
              style: const TextStyle(
                fontSize: 14.5,
                height: 1.55,
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
