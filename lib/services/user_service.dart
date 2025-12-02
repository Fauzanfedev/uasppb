import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class UserService {
  Future<Map<String, dynamic>> updateProfile({
    required int userId,
    required String name,
    required String email,
    required String phone,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/update_profile.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "user_id": userId,
        "name": name,
        "email": email,
        "phone": phone,
      }),
    );

    return json.decode(response.body);
  }
}
