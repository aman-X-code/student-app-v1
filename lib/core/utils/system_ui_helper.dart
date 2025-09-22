// lib/core/utils/system_ui_helper.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SystemUIHelper {
  /// Updates the system UI to match the provided navigation bar color.
  ///
  /// This method is now decoupled from any specific theme and can be used
  /// by any screen in the app. It automatically calculates the correct
  /// brightness for the navigation icons (light or dark) based on the
  /// luminance of the provided background color.
  static void updateSystemUI({required Color navigationBarColor}) {
    // Determine if the navigation bar color is dark or light.
    final Brightness iconBrightness =
        ThemeData.estimateBrightnessForColor(navigationBarColor) == Brightness.dark
            ? Brightness.light // Dark background, so use light icons
            : Brightness.dark; // Light background, so use dark icons

    final systemUiStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Edge-to-edge
      statusBarIconBrightness: iconBrightness,
      statusBarBrightness: iconBrightness == Brightness.light ? Brightness.dark : Brightness.light,

      // Use the exact color provided by the screen.
      systemNavigationBarColor: navigationBarColor,
      systemNavigationBarIconBrightness: iconBrightness,
      systemNavigationBarDividerColor: Colors.transparent, // Cleaner look
    );

    SystemChrome.setSystemUIOverlayStyle(systemUiStyle);
  }
}