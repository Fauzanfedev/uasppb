import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiConfig {
  // GANTI JADI DOBEL FOLDER:
  static const String _folderPath = "API_UAS/API_UAS"; 

  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost/$_folderPath";
    } else if (Platform.isAndroid) {
      return "http://10.0.2.2/$_folderPath";
    } else {
      return "http://localhost/$_folderPath";
    }
  }
}