import 'package:flutter/material.dart';

class AppColors {
  // Kita tambahkan '0xFF' di depan kode hex dari gambar kamu
  // agar Flutter bisa membacanya (FF adalah alpha/opacity 100%)
  
  static const Color deepRed = Color(0xFF892C3E);   // Warna Utama 1
  static const Color darkPink = Color(0xFFBE5478);  // Warna Utama 2
  static const Color lightPink = Color(0xFFFEA3B4); // Aksen / Background lembut
  static const Color lightGreen = Color(0xFFA1BF77); // Info / Success / Aksen
  static const Color darkGreen = Color(0xFF3B5B2A);  // Text / Aksen Gelap
  
  // Warna Netral (Putih & Hitam)
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}