import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Warna Utama (Neo-Brutalist Identity terinspirasi dari referensi dashboard)
  static const Color primary = Color(0xFFFACC15); // Kuning cerah ikonik
  static const Color primaryLight = Color(0xFFFDE047);
  static const Color primaryDark = Color(0xFFCA8A04); // Kuning gelap untuk kontras teks

  // Aksen Tinta Gelap (Border, Bayangan Tajam, & Teks Kontras)
  static const Color inkBlack = Color(0xFF141414);
  static const Color darkAccent = Color(0xFF141414);

  // Palet Warna Aksen Neo-Brutalisme (Cyan, Biru, Ungu, Hijau Mint, Kuning)
  static const Color brutalCyan = Color(0xFF4CE0D2);
  static const Color brutalBlue = Color(0xFF4D96FF);
  static const Color brutalPurple = Color(0xFFB388FF);
  static const Color brutalMint = Color(0xFF34D399);
  static const Color brutalYellow = Color(0xFFFACC15);
  static const Color brutalCoral = Color(0xFFFF6B6B);

  // Tema Terang (Kertas Krem + Grid Titik)
  static const Color lightBackground = Color(0xFFFAF8F2);
  static const Color lightDotGrid = Color(0xFFD5CFC0);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardAlt = Color(0xFFF6F3EA);
  static const Color lightTextPrimary = Color(0xFF141414);
  static const Color lightTextSecondary = Color(0xFF5C5C66);
  static const Color lightBorder = Color(0xFF141414); // Border hitam tegas
  static const Color lightSubtleBorder = Color(0xFFD8D2C5);

  // Tema Gelap (Karbon Gelap + Grid Titik)
  static const Color darkBackground = Color(0xFF131317);
  static const Color darkDotGrid = Color(0xFF2B2B35);
  static const Color darkCard = Color(0xFF1D1D24);
  static const Color darkCardAlt = Color(0xFF262630);
  static const Color darkTextPrimary = Color(0xFFF7F5F0);
  static const Color darkTextSecondary = Color(0xFFA8A8B3);
  static const Color darkBorder = Color(0xFF4E4E5E);
  static const Color darkStrongBorder = Color(0xFFE5E5EC);
  static const Color darkShadow = Color(0xFF000000);

  // Status Keuangan
  static const Color income = Color(0xFF16A34A); // Hijau tegas terbaca jelas
  static const Color incomeBright = Color(0xFF34D399); // Hijau mint cerah untuk badge
  static const Color incomeLight = Color(0xFFD1FAE5);
  static const Color expense = Color(0xFFEF4444); // Merah koral tegas
  static const Color expenseLight = Color(0xFFFEE2E2);

  // Status Dompet & Netral
  static const Color info = Color(0xFF3B82F6);
  static const Color secondary = Color(0xFF4D96FF);
  static const Color warning = Color(0xFFF59E0B);

  // Warna Aksen Per Duit (Selaras 4 Kartu Ringkasan Dashboard)
  static const Color duitHarian = Color(0xFFFACC15); // Kuning cerah
  static const Color duitSaldo = Color(0xFF4D96FF); // Biru elektrik
  static const Color duitTabungan = Color(0xFF34D399); // Hijau mint
  static const Color duitPencapaian = Color(0xFFA855F7); // Ungu cerah
  static const Color duitSemua = Color(0xFF4CE0D2); // Cyan segar

  /// Mengembalikan warna teks kontras (hitam pekat atau putih) untuk latar berwarna.
  static Color contrastText(Color background) {
    return background.computeLuminance() > 0.45 ? inkBlack : Colors.white;
  }

  /// Mengembalikan warna border Neo-Brutalisme sesuai tema.
  static Color borderFor(bool isDark) {
    return isDark ? darkBorder : lightBorder;
  }

  /// Mengembalikan warna bayangan keras Neo-Brutalisme sesuai tema.
  static Color shadowFor(bool isDark) {
    return isDark ? darkShadow : inkBlack;
  }

  /// Warna aksen yang tetap terbaca tajam saat dipakai sebagai teks/ikon di atas kartu terang.
  static Color readableAccent(Color accent, bool isDark) {
    if (!isDark && accent.computeLuminance() > 0.55) {
      return inkBlack;
    }
    return accent;
  }
}
