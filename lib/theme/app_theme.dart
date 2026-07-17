import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // BRAND AL FASYIMI
  static const String brandName = "AL Fasyimi Outdoor";
  
  // Palet Warna Premium Outdoor
  static const Color primary = Color(0xFF1B4332); // Forest Deep
  static const Color primaryLight = Color(0xFF2D6A4F);
  static const Color primarySoft = Color(0xFFD8F3DC);
  static const Color accent = Color(0xFFFF8C42); // Sunset Orange
  static const Color accentLight = Color(0xFFFFE8D6);
  static const Color accentDark = Color(0xFFE76F51);

  static const Color background = Color(0xFFFDFCF8); // Warm White
  static const Color surface = Colors.white;
  static const Color surface2 = Color(0xFFF5F1E8);
  static const Color textDark = Color(0xFF1C1C1E);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color textLight = Color(0xFFAEAEB2);
  static const Color border = Color(0xFFF0EDE5);
  static const Color success = Color(0xFF2D6A4F);
  static const Color error = Color(0xFFFF4D4D);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: surface,
        background: background,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: textDark,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  static TextStyle heading1 = GoogleFonts.plusJakartaSans(
    fontSize: 32, fontWeight: FontWeight.w800, color: textDark, height: 1.1, letterSpacing: -1.0,
  );
  static TextStyle heading2 = GoogleFonts.plusJakartaSans(
    fontSize: 24, fontWeight: FontWeight.w700, color: textDark, letterSpacing: -0.5,
  );
  static TextStyle heading3 = GoogleFonts.plusJakartaSans(
    fontSize: 18, fontWeight: FontWeight.w700, color: textDark,
  );
  static TextStyle bodyBold = GoogleFonts.plusJakartaSans(
    fontSize: 15, fontWeight: FontWeight.w600, color: textDark,
  );
  static TextStyle bodyRegular = GoogleFonts.plusJakartaSans(
    fontSize: 14, fontWeight: FontWeight.w400, color: textGrey, height: 1.5,
  );
  static TextStyle caption = GoogleFonts.plusJakartaSans(
    fontSize: 12, fontWeight: FontWeight.w500, color: textLight,
  );

  static BoxDecoration cardDecoration = BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: border),
    boxShadow: [
      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 24, offset: const Offset(0, 8)),
      BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 2, offset: const Offset(0, 1)),
    ],
  );

  static BoxDecoration softDecoration = BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(color: primary.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 10)),
    ],
  );

  static LinearGradient primaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primary],
  );

  static LinearGradient accentGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFFFF6B35)],
  );

  static LinearGradient darkGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0xCC000000)],
  );
}
