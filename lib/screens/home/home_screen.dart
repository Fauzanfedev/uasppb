import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // Wajib: flutter pub add intl
import '../../constants/app_colors.dart';
import '../../models/event_model.dart';
import '../../services/event_service.dart';
// import '../event/event_detail_screen.dart'; // Uncomment jika file detail sudah ada

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = "User";
  List<EventModel> _events = [];
  bool _isLoading = true;
  String _errorMessage = "";

  @override
  void initState() {
    super.initState();
    _loadUserName();
    _fetchEvents();
  }

  // 1. Ambil Nama User dari SharedPreferences
  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('userName') ?? "Lokatick User";
    });
  }

  // 2. Ambil Data Event dari API
  Future<void> _fetchEvents() async {
    try {
      final data = await EventService().getEvents();
      if (mounted) {
        setState(() {
          _events = data;
          _isLoading = false;
          _errorMessage = "";
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = "Gagal memuat data: $e";
        });
      }
    }
  }

  // Helper Format Rupiah
  String _formatCurrency(int price) {
    try {
      return NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0).format(price);
    } catch (e) {
      return "Rp $price";
    }
  }

  // Helper Format Tanggal
  String _formatDate(DateTime date) {
    try {
      return DateFormat('d MMM yyyy').format(date);
    } catch (e) {
      return date.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Background abu muda
      
      // --- HEADER HALO USER ---
      appBar: AppBar(
        backgroundColor: AppColors.deepRed,
        elevation: 0,
        automaticallyImplyLeading: false, // Hilangkan tombol back
        toolbarHeight: 70, // Sedikit lebih tinggi biar lega
        title: Row(
          children: [
            // Foto Profil Kecil (Hiasan)
            const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: AppColors.deepRed),
            ),
            const SizedBox(width: 12),
            // Teks Sapaan
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Selamat Datang,",
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
                Text(
                  "$_userName", // Nama User Muncul Disini
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {}, // Nanti buat fitur notifikasi
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: _fetchEvents, // Fitur Tarik ke bawah buat refresh
        color: AppColors.deepRed,
        child: SingleChildScrollView( // Agar satu layar bisa discroll
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // --- 1. BANNER IKLAN ---
              _buildBannerSection(),

              // --- 2. JUDUL SECTION ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Rekomendasi Event",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: _fetchEvents,
                      child: const Text("Lihat Semua", style: TextStyle(color: AppColors.deepRed)),
                    ),
                  ],
                ),
              ),

              // --- 3. LIST EVENT DARI DATABASE ---
              _buildEventList(),
              
              const SizedBox(height: 20), // Spasi bawah
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET BANNER
  Widget _buildBannerSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      width: double.infinity,
      height: 140, // Tinggi banner dibuat pendek
      decoration: BoxDecoration(
        color: AppColors.deepRed, // Warna backup kalau gambar gagal load
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          // Gambar Banner Placeholder (Bisa diganti URL asli nanti)
          image: NetworkImage("https://placehold.co/600x200/892C3E/FFFFFF/png?text=Diskon+Spesial+Hari+Ini!"), 
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Container(
        // Overlay gradasi biar teks makin kebaca (opsional)
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.3), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
      ),
    );
  }

  // WIDGET LIST EVENT
  Widget _buildEventList() {
    // A. Kondisi Loading
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 50),
        child: Center(child: CircularProgressIndicator(color: AppColors.deepRed)),
      );
    }

    // B. Kondisi Error
    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 40),
              const SizedBox(height: 10),
              Text(_errorMessage, textAlign: TextAlign.center),
              TextButton(onPressed: _fetchEvents, child: const Text("Coba Lagi")),
            ],
          ),
        ),
      );
    }

    // C. Kondisi Data Kosong
    if (_events.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text("Belum ada event tersedia."),
        ),
      );
    }

    // D. Kondisi Ada Data (Tampilkan List Vertikal)
    return ListView.builder(
      shrinkWrap: true, // PENTING: Agar ListView bisa di dalam SingleChildScrollView
      physics: const NeverScrollableScrollPhysics(), // Scroll ikut induknya
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _events.length,
      itemBuilder: (context, index) {
        final event = _events[index];
        return _buildEventCard(event);
      },
    );
  }

  // WIDGET KARTU EVENT
  Widget _buildEventCard(EventModel event) {
    return GestureDetector(
      onTap: () {
        // Navigasi ke Detail (Nanti diaktifkan)
        // Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetailScreen(event: event)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            // GAMBAR (KIRI)
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              child: Image.network(
                // Ganti URL sesuai config kamu (10.0.2.2 atau localhost)
                "http://localhost/API_UAS/API_UAS/${event.thumbnail}", 
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (ctx, _, __) => Container(
                  width: 110, height: 110, color: Colors.grey[200], 
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),
            
            // INFO (KANAN)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tanggal
                    Text(
                      _formatDate(event.date),
                      style: const TextStyle(color: AppColors.deepRed, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    // Judul Event
                    Text(
                      event.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Lokasi
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            event.location,
                            style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Harga
                    Text(
                      _formatCurrency(event.price),
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.darkGreen),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}