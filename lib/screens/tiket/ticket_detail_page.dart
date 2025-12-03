import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:pdf/pdf.dart';

class TicketDetailPage extends StatelessWidget {
  final Map<String, dynamic> order;

  const TicketDetailPage({super.key, required this.order});

  // ========== WARNA UTAMA =============
  static const deepRed = Color(0xFF892C3E);
  static const darkPink = Color(0xFFBE5478);
  static const lightPink = Color(0xFFFEA3B4);
  static const lightGreen = Color(0xFFA1BF77);
  static const darkGreen = Color(0xFF3B5B2A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 189, 213), // PUTIH BERSIH

      // =======================
      // APPBAR
      // =======================
      appBar: AppBar(
        backgroundColor: darkPink,
        foregroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Detail Tiket",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // =======================
      // BODY
      // =======================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // =============================
            // THUMBNAIL EVENT
            // =============================
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 220,
                width: double.infinity,
                color: Colors.grey[200],
                child: order["thumbnail"] != null
                    ? Image.network(
                        order["thumbnail"],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      )
                    : const Icon(Icons.image, size: 60, color: Colors.black54),
              ),
            ),

            const SizedBox(height: 20),

            // =============================
            // CARD DETAIL TIKET
            // =============================
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  // TOP AREA
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order["title"] ?? "Event",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 12),
                        rowInfo(Icons.location_on, order["location"]),
                        const SizedBox(height: 8),
                        rowInfo(Icons.calendar_today, order["date"]),
                      ],
                    ),
                  ),

                  // SOBEKAN
                  Container(
                    height: 22,
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Color(0xFFE0E0E0)),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        circleCut(),
                        Expanded(
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  (constraints.maxWidth / 12).floor(),
                                  (index) => Container(
                                    width: 6,
                                    height: 1,
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        circleCut(),
                      ],
                    ),
                  ),

                  // DETAIL AREA
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ticketDetailRow("Jumlah Tiket", "${order["quantity"]}"),
                        ticketDetailRow("Total Harga", "Rp ${order["total_price"]}"),
                        ticketDetailRow("Status", order["status"]),
                        ticketDetailRow("Tanggal Pembelian", order["created_at"] ?? "-"),
                        ticketDetailRow("Event ID", "${order["event_id"]}"),
                        ticketDetailRow("Order ID", "${order["order_id"]}"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // =============================
            // QR CODE
            // =============================
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  )
                ],
              ),
              child: Column(
                children: [
                  QrImageView(
                    data: "ORDER-${order["order_id"]}-${order["event_id"]}",
                    size: 180,
                    version: QrVersions.auto,
                    foregroundColor: Colors.black, // QR hitam biar profesional
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Tunjukkan QR saat check-in",
                    style: TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // =============================
            // DOWNLOAD BUTTON
            // =============================
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: deepRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () => generatePdf(order),
              icon: const Icon(Icons.download),
              label: const Text("Download Tiket (PDF)"),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // =============================
  // PDF GENERATOR
  // =============================
  Future<void> generatePdf(Map<String, dynamic> order) async {
    final pdf = pw.Document();

    final qrImage = await QrPainter(
      data: "ORDER-${order["order_id"]}-${order["event_id"]}",
      version: QrVersions.auto,
    ).toImageData(200);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              order["title"] ?? "Tiket Event",
              style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 10),

            pw.Text("Lokasi: ${order["location"]}"),
            pw.Text("Tanggal: ${order["date"]}"),
            pw.Text("Jumlah Tiket: ${order["quantity"]}"),
            pw.Text("Total Harga: Rp ${order["total_price"]}"),
            pw.Text("Status: ${order["status"]}"),

            pw.SizedBox(height: 20),
            pw.Text("QR Code:", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),

            if (qrImage != null)
              pw.Image(pw.MemoryImage(qrImage.buffer.asUint8List())),
          ],
        ),
      ),
    );

    await Printing.layoutPdf(onLayout: (_) => pdf.save());
  }

  // =============================
  // Helper Widgets
  // =============================

  Widget rowInfo(IconData icon, String? text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text ?? "-",
            style: const TextStyle(fontSize: 14, color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget ticketDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black87)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: deepRed, // Highlight penting
            ),
          ),
        ],
      ),
    );
  }

  Widget circleCut() {
    return Container(
      width: 22,
      height: 22,
      decoration: const BoxDecoration(
        color: Colors.white, // FIX: supaya sobekan nyatu dengan background
        shape: BoxShape.circle,
      ),
    );
  }
}
