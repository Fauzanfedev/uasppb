import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/api_config.dart';
import '../models/event_model.dart';

class EventService {
  Future<List<EventModel>> getEvents() async {
    // Pastikan ini memanggil ApiConfig.baseUrl
    final url = Uri.parse("${ApiConfig.baseUrl}/get_events.php");

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == true) {
          List<dynamic> list = data['data'];
          return list.map((e) => EventModel.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      // Kita print errornya biar kebaca di terminal
      print("Error EventService: $e"); 
      rethrow; // Lempar errornya biar Home Screen tau
    }
  }
}