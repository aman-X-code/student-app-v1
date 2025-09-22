import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  // Default to system theme, which will be loaded and potentially overridden.
  ThemeModeNotifier() : super(ThemeMode.system) {
    _loadThemeMode();
    _setupSystemThemeListener();
  }

  static const String _themeModeKey = 'theme_mode';

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    // Read the stored value as an integer index.
    final themeIndex = prefs.getInt(_themeModeKey);

    if (themeIndex != null && themeIndex < ThemeMode.values.length) {
      // If a valid index is stored, use it.
      state = ThemeMode.values[themeIndex];
    } else {
      // Otherwise, the default remains ThemeMode.system.
      // No need to do anything here.
    }
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (state == themeMode) return; // Avoid unnecessary updates
    state = themeMode;
    final prefs = await SharedPreferences.getInstance();
    // Save the theme mode by its index for robustness.
    await prefs.setInt(_themeModeKey, themeMode.index);

    // Update system UI to match the new theme
    _updateSystemUIForTheme(themeMode);
  }

  void _setupSystemThemeListener() {
    // Listen to system theme changes when in system mode
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        () {
      if (state == ThemeMode.system) {
        _updateSystemUIForTheme(ThemeMode.system);
      }
    };
  }

  void _updateSystemUIForTheme(ThemeMode themeMode) {
    // For system theme, we need to check the actual platform brightness
    bool isDark;
    if (themeMode == ThemeMode.system) {
      // Get the current platform brightness
      final platformBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      isDark = platformBrightness == Brightness.dark;
    } else {
      isDark = themeMode == ThemeMode.dark;
    }

    final backgroundColor =
        isDark ? AppTheme.darkBackground : AppTheme.lightBackground;
    final iconBrightness = isDark ? Brightness.light : Brightness.dark;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: iconBrightness,
        statusBarBrightness: iconBrightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        systemNavigationBarColor: backgroundColor,
        systemNavigationBarIconBrightness: iconBrightness,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );
  }

  // The binary toggleTheme method is no longer needed with three options.

  @override
  void dispose() {
    // Clean up the system theme listener
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        null;
    super.dispose();
  }
}

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(),
);
