import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/optimized_preferences.dart';

/// Optimized theme provider with better performance patterns
class OptimizedThemeModeNotifier extends StateNotifier<ThemeMode> {
  OptimizedThemeModeNotifier() : super(ThemeMode.system) {
    _loadThemeMode();
  }

  static const String _themeModeKey = 'theme_mode';

  /// Load theme mode using optimized preferences
  Future<void> _loadThemeMode() async {
    await OptimizedPreferences.initialize();

    final themeModeString = OptimizedPreferences.getString(_themeModeKey);
    if (themeModeString != null) {
      final themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.toString() == themeModeString,
        orElse: () => ThemeMode.system,
      );

      // Only update state if it's different to avoid unnecessary rebuilds
      if (state != themeMode) {
        state = themeMode;
      }
    }
  }

  /// Set theme mode with optimized storage
  Future<void> setThemeMode(ThemeMode themeMode) async {
    // Early return if same value to prevent unnecessary operations
    if (state == themeMode) return;

    // Update state immediately for responsive UI
    state = themeMode;

    // Save to storage asynchronously
    await OptimizedPreferences.setString(_themeModeKey, themeMode.toString());
  }

  /// Toggle between light and dark themes (system excluded)
  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await setThemeMode(newMode);
  }

  /// Cycle through all theme modes
  Future<void> cycleThemeMode() async {
    const modes = ThemeMode.values;
    final currentIndex = modes.indexOf(state);
    final nextIndex = (currentIndex + 1) % modes.length;
    await setThemeMode(modes[nextIndex]);
  }

  /// Reset to system theme
  Future<void> resetToSystem() async {
    await setThemeMode(ThemeMode.system);
  }
}

/// Optimized theme mode provider
final optimizedThemeModeProvider =
    StateNotifierProvider<OptimizedThemeModeNotifier, ThemeMode>(
  (ref) => OptimizedThemeModeNotifier(),
);

/// Selector for current brightness (reduces rebuilds)
final currentBrightnessProvider = Provider<Brightness>((ref) {
  final themeMode = ref.watch(optimizedThemeModeProvider);

  // This would need platform brightness, but for demo purposes:
  switch (themeMode) {
    case ThemeMode.light:
      return Brightness.light;
    case ThemeMode.dark:
      return Brightness.dark;
    case ThemeMode.system:
      // In real implementation, get from MediaQuery or platform
      return Brightness.light; // Default fallback
  }
});

/// Selector for checking if dark mode is active
final isDarkModeProvider = Provider<bool>((ref) {
  return ref.watch(currentBrightnessProvider) == Brightness.dark;
});
