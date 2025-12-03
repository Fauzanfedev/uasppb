import 'dart:convert';
import 'package:http/http.dart' as http;
// Pastikan path ini benar sesuai struktur foldermu
import '../services/api_config.dart'; 

class UserService {
  
  // 1. AMBIL DATA USER (Untuk refresh halaman profil)
  Future<Map<String, dynamic>> getUserById(int id) async {
    // Sesuaikan URL ini kalau temanmu pakai folder API_UAS dobel
    final url = Uri.parse("${ApiConfig.baseUrl}/get_user.php");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"id": id}), // Pastikan PHP terima 'id'
      );

      // Cek apakah server membalas dengan HTML Error (Bukan JSON)
      if (!response.body.trim().startsWith("{")) {
        return {
          "status": false,
          "message": "Server Error (HTML Response): ${response.body}"
        };
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": false, "message": "Koneksi Error: $e"};
    }
  }

  // 2. UPDATE PROFILE
  Future<Map<String, dynamic>> updateProfile({
    required int userId,
    required String name,
    required String email,
    required String phone,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/update_profile.php");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": userId, // Cek PHP: butuh 'id' atau 'user_id'?
          "name": name,
          "email": email,
          "phone": phone,
        }),
      );

      if (!response.body.trim().startsWith("{")) {
        return {
          "status": false,
          "message": "Server Error (HTML Response): ${response.body}"
        };
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": false, "message": "Koneksi Error: $e"};
    }
  }
  
  // 3. GANTI PASSWORD
  Future<Map<String, dynamic>> changePassword({
    required int userId,
    required String currentPass,
    required String newPass,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/change_password.php");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": userId,
          "current_password": currentPass, // Cek PHP terima key apa
          "new_password": newPass,
        }),
      );

      if (!response.body.trim().startsWith("{")) {
        return {
          "status": false,
          "message": "Server Error: ${response.body}"
        };
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": false, "message": "Error: $e"};
    }
  }
}