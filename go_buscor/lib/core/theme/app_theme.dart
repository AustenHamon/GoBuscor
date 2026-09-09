import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Warm amber + deep charcoal palette inspired by SA sunset / bus life
  static const Color primary = Color(0xFFE8A020);
  static const Color primaryDark = Color(0xFFC47F0A);
  static const Color accent = Color(0xFF2EC4B6);
  static const Color surface = Color(0xFF1C1C2E);
  static const Color surfaceCard = Color(0xFF28283E);
  static const Color surfaceCardLight = Color(0xFF32324A);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color statusCurrent = Color(0xFF2EC4B6);
  static const Color statusUpcoming = Color(0xFFE8A020);
  static const Color statusLater = Color(0xFF6C6C8A);
  static const Color statusDeparted = Color(0xFF4A4A6A);

//light theme colors
  static const Color lightSurface = Color(0xFFF5F5F5);

  // light theme text colors
  static const Color lightTextPrimary = Colors.black;



  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accent,
        surface: surface,
        onPrimary: Colors.black,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.spaceGroteskTextTheme().apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        titleTextStyle: GoogleFonts.spaceMono(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
        iconTheme: const IconThemeData(color: textPrimary),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceCard,
        selectedColor: primary,
        labelStyle: GoogleFonts.spaceGrotesk(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  static ThemeData? get lightTheme => null;
}