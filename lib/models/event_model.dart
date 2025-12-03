class EventModel {
  final int id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String thumbnail;
  final int price;
  final int quota;
  final int sold;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.thumbnail,
    required this.price,
    required this.quota,
    required this.sold,
  });

  // Fungsi ini mengubah data mentah dari PHP (JSON) menjadi data Flutter (Object)
  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      // Aman: Ubah ke String dulu baru ke Int, biar gak error
      id: int.tryParse(json['id'].toString()) ?? 0,
      
      title: json['title'] ?? "Tanpa Judul",
      description: json['description'] ?? "",
      
      // Aman: Parsing tanggal dari format SQL (contoh: 2025-03-12)
      date: DateTime.tryParse(json['date'].toString()) ?? DateTime.now(),
      
      location: json['location'] ?? "Lokasi tidak diketahui",
      
      // Path gambar (misal: img/music.jpg)
      thumbnail: json['thumbnail'] ?? "", 
      
      price: int.tryParse(json['price'].toString()) ?? 0,
      quota: int.tryParse(json['quota'].toString()) ?? 0,
      sold: int.tryParse(json['sold'].toString()) ?? 0,
    );
  }
}