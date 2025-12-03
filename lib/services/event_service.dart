import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class EventService {
  // GET SEMUA EVENT
  Future<List<dynamic>> getEvents() async {
    final url = Uri.parse("${ApiConfig.baseUrl}/get_events.php");

    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data["status"] == true) {
      return data["events"];
    }
    return [];
  }

  // GET DETAIL EVENT
  Future<Map<String, dynamic>?> getEventDetail(int eventId) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/get_event_detail.php?id=$eventId");

    final response = await http.get(url);
    final data = json.decode(response.body);

    if (data["status"] == true) {
      return data["event"];
    }
    return null;
  }
}
