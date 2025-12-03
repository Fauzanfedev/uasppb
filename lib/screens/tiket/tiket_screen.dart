import 'package:flutter/material.dart';
import '../../services/order_service.dart';
import '../../constants/app_colors.dart';
import 'ticket_detail_page.dart';

class TiketScreen extends StatefulWidget {
  const TiketScreen({super.key});

  @override
  State<TiketScreen> createState() => _TiketScreenState();
}

class _TiketScreenState extends State<TiketScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _allTickets = [];
  List<dynamic> _filteredTickets = [];
  bool _isLoading = true;

  final int userId = 1;

  // WARNA UTAMA TEMA BARU
  static const deepRed = Color(0xFF892C3E);
  static const darkPink = Color(0xFFBE5478);
  static const lightPink = Color(0xFFFEA3B4);
  static const lightGreen = Color(0xFFA1BF77);
  static const darkGreen = Color(0xFF3B5B2A);

  @override
  void initState() {
    super.initState();
    _loadTickets();
  }

  Future<void> _loadTickets() async {
    final tickets = await OrderService().getMyOrders(userId);

    setState(() {
      _allTickets = tickets;
      _filteredTickets = tickets;
      _isLoading = false;
    });
  }

  void _searchTickets(String query) {
    setState(() {
      _filteredTickets = _allTickets.where((ticket) {
        final title = ticket["title"].toString().toLowerCase();
        return title.contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔍 Search Bar — tema hijau soft
              Container(
                decoration: BoxDecoration(
                  color: lightGreen.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchController,
                  onChanged: _searchTickets,
                  decoration: const InputDecoration(
                    hintText: "Cari tiket...",
                    hintStyle: TextStyle(color: Colors.black54),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.black87),
                  ),
                  style: const TextStyle(color: Colors.black),
                ),
              ),

              const SizedBox(height: 20),

              /// 📄 List Tiket
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator(color: darkGreen))
                    : _filteredTickets.isEmpty
                        ? Text(
                            "Belum ada tiket",
                            style: TextStyle(
                              color: darkGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        : ListView.builder(
                            itemCount: _filteredTickets.length,
                            itemBuilder: (context, i) {
                              final t = _filteredTickets[i];

                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => TicketDetailPage(order: t),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 6,
                                        offset: Offset(0, 3),
                                      )
                                    ],
                                  ),
                                  child: Row(
                                    children: [

                                      /// Thumbnail
                                      ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(14),
                                          bottomLeft: Radius.circular(14),
                                        ),
                                        child: Image.network(
                                          t["thumbnail"],
                                          width: 90,
                                          height: 90,
                                          fit: BoxFit.cover,
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      /// Informasi Event
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [

                                              /// Judul
                                              Text(
                                                t["title"],
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: darkGreen,
                                                ),
                                              ),

                                              const SizedBox(height: 4),

                                              /// Lokasi
                                              Text(
                                                t["location"],
                                                style: TextStyle(
                                                  color: Colors.grey[700],
                                                ),
                                              ),

                                              const SizedBox(height: 6),

                                              /// Jumlah tiket
                                              Text(
                                                "Jumlah tiket: ${t["quantity"]}",
                                                style: TextStyle(
                                                  color: lightGreen.darken(0.4),
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// EXTENSION UNTUK GELAPIN WARNA HIJAU DI TEKS
extension ColorShade on Color {
  Color darken([double amount = .1]) {
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0, 1));
    return hslDark.toColor();
  }
}
