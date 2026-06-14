import 'package:flutter/material.dart';

/// Semua warna PanelKita dikumpulkan di sini biar konsisten
/// dan mudah diubah di satu tempat untuk semua screen.
class AppColors {
  // Warna utama
  static const Color primary = Color(0xFF1E3A8A); // Deep Blue
  static const Color accent = Color(0xFF0EA5E9); // Teal / Light Blue

  // Warna status
  static const Color success = Color(0xFF16A34A);
  static const Color successBg = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFFD97706);
  static const Color warningBg = Color(0xFFFEF9C3);
  static const Color warningBorder = Color(0xFFFDE68A);

  static const Color error = Color(0xFFDC2626);

  // Tint biru untuk card info / summary
  static const Color blueTintBg = Color(0xFFEFF6FF);
  static const Color blueTintBorder = Color(0xFFBFDBFE);

  // Warna teks
  static const Color text1 = Color(0xFF0F172A); // Heading utama
  static const Color text2 = Color(0xFF334155); // Body teks
  static const Color text3 = Color(0xFF64748B); // Subtitle / muted
  static const Color text4 = Color(0xFF94A3B8); // Placeholder / hint

  // Border & surface
  static const Color border = Color(0xFFCBD5E1);
  static const Color borderLight = Color(0xFFE2E8F0);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF1F5F9); // BG halaman Home & Form
  static const Color loginBackground = Color(0xFFF8FAFC); // BG halaman Login
}