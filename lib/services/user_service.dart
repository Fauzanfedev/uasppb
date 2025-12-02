import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class UserService {
  // Ambil data user berdasarkan ID
  Future<Map<String, dynamic>> getUserById(int id) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/get_user.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"id": id}),
    );

    // Debug kalau dapat HTML (berarti backend error)
    if (!response.body.trim().startsWith("{")) {
      return {
        "status": false,
        "message": "Server returned invalid response: ${response.body}"
      };
    }

    return jsonDecode(response.body);
  }

  // Update profile user
  Future<Map<String, dynamic>> updateProfile({
    required int userId,
    required String name,
    required String email,
    required String phone,
    String password = "",
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/update_profile.php");

    final body = {
      "id": userId,
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (!response.body.trim().startsWith("{")) {
      return {
        "status": false,
        "message": "Server returned invalid response: ${response.body}"
      };
    }

    return jsonDecode(response.body);
  }
  
  // Ganti password
  Future<Map<String, dynamic>> changePassword({
    required int userId,
    required String currentPass,
    required String newPass,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/change_password.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": userId,
        "current": currentPass,
        "new": newPass,
      }),
    );

    if (!response.body.trim().startsWith("{")) {
      return {
        "status": false,
        "message": "Invalid server response: ${response.body}"
      };
    }

    return jsonDecode(response.body);
  }
}
