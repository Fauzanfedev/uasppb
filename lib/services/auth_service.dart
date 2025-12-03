import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class AuthService {
  // REGISTER
  Future<Map<String, dynamic>> register(String name, String email, String password, String phone) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/register.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "name": name,
        "email": email,
        "password": password,
        "phone": phone,
      }),
    );

    return json.decode(response.body);
  }

  // LOGIN
  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/login.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "email": email,
        "password": password,
      }),
    );

    return json.decode(response.body);
  }
}
