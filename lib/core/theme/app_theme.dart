import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // --- Core Brand Colors ---
  static const Color primaryColor = Color(0xFF3B82F6);
  static const Color secondaryColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color successColor = Color(0xFF10B981);

  // --- Light Theme Colors ---
  static const Color lightBackground =
      Color(0xFFFAFAFA); // Standard off-white background
  static const Color lightSurface =
      Color(0xFFEEEEEE); // Soft grey for cards/surfaces
  static const Color lightOnSurface =
      Color(0xFF1E293B); // Dark text for high contrast
  static const Color lightSecondaryContainer = Color(0xFFF1F5F9);

  // --- Material Design Dark Theme Colors ---
  static const Color darkBackground =
      Color(0xFF121212); // Standard dark grey background
  static const Color darkSurface =
      Color(0xFF1E1E1E); // Elevated surface, a step lighter
  static const Color darkOnSurface =
      Color(0xFFE0E0E0); // Off-white text to reduce glare
  static const Color darkSecondaryContainer = Color(0xFF2C2C2C);

  // --- Login Screen Specific Colors ---
  // Light mode colors
  static const Color lightSchoolNameColor = Color(0xFFC7D53F);
  static const Color lightAppTitleColor = Color(0xFF97C344);
  static const Color lightBackgroundColor = Color(0xFFF8F6F0);

  // Dark mode colors
  static const Color darkSchoolNameColor = Color(0xFFD6EB0C);
  static const Color darkAppTitleColor = Color(0xFF90D40D);

  // --- Theme-aware Color Helper Methods ---
  static Color getSchoolNameColor(bool isDark) {
    return isDark ? darkSchoolNameColor : lightSchoolNameColor;
  }

  static Color getAppTitleColor(bool isDark) {
    return isDark ? darkAppTitleColor : lightAppTitleColor;
  }

  static Color getWelcomeTextColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark
        ? Colors.white.withValues(alpha: 0.9)
        : Theme.of(context).colorScheme.onSurface;
  }

  static Color getTaglineColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? Colors.grey.shade400 : Colors.grey.shade600;
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
        surface: lightSurface,
        onSurface: lightOnSurface,
        secondaryContainer: lightSecondaryContainer,
      ),
      textTheme: _textTheme(lightOnSurface),
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      inputDecorationTheme: _inputDecorationTheme(false),
      cardTheme: _cardTheme(false),
      appBarTheme: _appBarTheme(false),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(false),
      scaffoldBackgroundColor: lightBackground,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
        surface: darkSurface,
        onSurface: darkOnSurface,
        secondaryContainer: darkSecondaryContainer,
      ),
      textTheme: _textTheme(darkOnSurface),
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      inputDecorationTheme: _inputDecorationTheme(true),
      cardTheme: _cardTheme(true),
      appBarTheme: _appBarTheme(true),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(true),
      scaffoldBackgroundColor: darkBackground,
    );
  }

  static TextTheme _textTheme(Color color) {
    final baseTextTheme = GoogleFonts.quicksandTextTheme();
    return baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge
          ?.copyWith(fontWeight: FontWeight.w700, color: color),
      displayMedium: baseTextTheme.displayMedium
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
      displaySmall: baseTextTheme.displaySmall
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
      headlineLarge: baseTextTheme.headlineLarge
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
      headlineMedium: baseTextTheme.headlineMedium
          ?.copyWith(fontWeight: FontWeight.w500, color: color),
      headlineSmall: baseTextTheme.headlineSmall
          ?.copyWith(fontWeight: FontWeight.w500, color: color),
      titleLarge: baseTextTheme.titleLarge
          ?.copyWith(fontWeight: FontWeight.w500, color: color),
      titleMedium: baseTextTheme.titleMedium
          ?.copyWith(fontWeight: FontWeight.w500, color: color),
      titleSmall: baseTextTheme.titleSmall
          ?.copyWith(fontWeight: FontWeight.w500, color: color),
      bodyLarge: baseTextTheme.bodyLarge
          ?.copyWith(fontWeight: FontWeight.w400, color: color),
      bodyMedium: baseTextTheme.bodyMedium
          ?.copyWith(fontWeight: FontWeight.w400, color: color),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w400, color: color.withValues(alpha: 0.7)),
      labelLarge: baseTextTheme.labelLarge
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
      labelMedium: baseTextTheme.labelMedium
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
      labelSmall: baseTextTheme.labelSmall
          ?.copyWith(fontWeight: FontWeight.w600, color: color),
    );
  }

  static ElevatedButtonThemeData get _elevatedButtonTheme {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: GoogleFonts.quicksand(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static OutlinedButtonThemeData get _outlinedButtonTheme {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: GoogleFonts.quicksand(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static InputDecorationTheme _inputDecorationTheme(bool isDark) {
    return InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      filled: true,
      fillColor: isDark ? darkSurface : lightSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  static CardThemeData _cardTheme(bool isDark) {
    return CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        // --- FIX: Added border to CardThemeData for light mode ---
        side: BorderSide(
          color: isDark
              ? Colors.white.withValues(alpha: 0.15)
              : const Color(0xFFE0E0E0),
          width: 1.5,
        ),
        // --- END OF FIX ---
      ),
      color: isDark ? darkSurface : lightSurface,
      shadowColor: Colors.black.withValues(alpha: 0.05),
    );
  }

  static AppBarTheme _appBarTheme(bool isDark) {
    return AppBarTheme(
      elevation: 0,
      backgroundColor: isDark ? darkBackground : lightBackground,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.quicksand(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: isDark ? darkOnSurface : lightOnSurface,
      ),
      iconTheme: IconThemeData(
        color: isDark ? darkOnSurface : lightOnSurface,
      ),
    );
  }

  static BottomNavigationBarThemeData _bottomNavigationBarTheme(bool isDark) {
    return BottomNavigationBarThemeData(
      backgroundColor: isDark ? darkBackground : lightBackground,
      selectedItemColor: primaryColor,
      unselectedItemColor:
          (isDark ? darkOnSurface : lightOnSurface).withValues(alpha: 0.6),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      showUnselectedLabels: true,
      showSelectedLabels: true,
    );
  }
}
