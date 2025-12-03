import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class OrderService {
  /// CREATE ORDER
  Future<Map<String, dynamic>> createOrder({
    required int userId,
    required int eventId,
    required int quantity,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/create_order.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "user_id": userId,
        "event_id": eventId,
        "quantity": quantity,
      }),
    );

    return json.decode(response.body);
  }

  /// GET MY ORDERS
  Future<List<dynamic>> getMyOrders(int userId) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/get_my_orders.php?user_id=$userId");

    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data["status"] == true) {
      return data["orders"]; // ← FIX DISINI
    }

    return [];
  }
}
