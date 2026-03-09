import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Design Tokens from JSX
  static const Color primary = Color(0xFF0057FF);
  static const Color primaryDark = Color(0xFF003FBF);
  static const Color primarySoft = Color(0xFFEEF3FF);
  static const Color accent = Color(0xFF00C896);
  static const Color accentSoft = Color(0xFFE6FAF5);
  static const Color orange = Color(0xFFFF6B2B);
  static const Color orangeSoft = Color(0xFFFFF0EA);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleSoft = Color(0xFFF3EEFF);
  static const Color gold = Color(0xFFF59E0B);
  static const Color goldSoft = Color(0xFFFFFBEB);
  static const Color bg = Color(0xFFF5F7FC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE4EAF4);
  static const Color text = Color(0xFF0D1B3E);
  static const Color mid = Color(0xFF4A5578);
  static const Color soft = Color(0xFF8895B3);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerSoft = Color(0xFFFEF2F2);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x120D1B3E), blurRadius: 10, offset: Offset(0, 2)),
  ];
}

class AppDesign {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.white,
      background: AppColors.bg,
      error: AppColors.danger,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: 1.5,
    ),
    textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
      displayLarge: GoogleFonts.dmSerifDisplay(
        fontSize: 42,
        color: AppColors.text,
        letterSpacing: -1.5,
      ),
      displayMedium: GoogleFonts.dmSerifDisplay(
        fontSize: 26,
        color: AppColors.text,
      ),
      displaySmall: GoogleFonts.dmSerifDisplay(
        fontSize: 20,
        color: AppColors.text,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.text,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        color: AppColors.mid,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        color: AppColors.mid,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.soft,
        letterSpacing: 0.5,
      ),
    ),
  );

  static BoxDecoration get cardDecoration => BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: AppColors.border, width: 1.5),
    boxShadow: AppColors.cardShadow,
  );
}
