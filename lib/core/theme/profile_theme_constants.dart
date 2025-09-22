// lib/core/theme/profile_theme_constants.dart

import 'package:flutter/material.dart';

/// Constants for consistent Material 3 design across profile screens
class ProfileThemeConstants {
  // Spacing constants following Material 3 guidelines
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 12.0;
  static const double spacingL = 16.0;
  static const double spacingXL = 20.0;
  static const double spacingXXL = 24.0;
  static const double spacingXXXL = 32.0;

  // Border radius constants
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 12.0;
  static const double borderRadiusL = 16.0;
  static const double borderRadiusXL = 20.0;

  // Icon sizes
  static const double iconSizeS = 20.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;
  static const double iconSizeXL = 48.0;

  // Container padding
  static const EdgeInsets screenPadding = EdgeInsets.all(spacingXL);
  static const EdgeInsets cardPadding = EdgeInsets.all(spacingL);
  static const EdgeInsets tilePadding = EdgeInsets.all(spacingL);
  static const EdgeInsets sectionPadding =
      EdgeInsets.symmetric(vertical: spacingXXXL);

  /// Creates a consistent card decoration for profile screens
  static BoxDecoration cardDecoration(BuildContext context) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(borderRadiusL),
      border: Border.all(
        color: theme.colorScheme.outline.withValues(alpha: 0.2),
      ),
    );
  }

  /// Creates a consistent container decoration for interactive elements
  static BoxDecoration interactiveDecoration(BuildContext context,
      {bool isActive = false}) {
    final theme = Theme.of(context);
    return BoxDecoration(
      color: isActive
          ? theme.colorScheme.primary.withValues(alpha: 0.1)
          : theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(borderRadiusM),
      border: Border.all(
        color: isActive
            ? theme.colorScheme.primary.withValues(alpha: 0.3)
            : theme.colorScheme.outline.withValues(alpha: 0.2),
      ),
    );
  }

  /// Creates consistent section header text style
  static TextStyle? sectionHeaderStyle(BuildContext context) {
    final theme = Theme.of(context);
    return theme.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: theme.colorScheme.primary,
    );
  }

  /// Creates consistent section subtitle text style
  static TextStyle? sectionSubtitleStyle(BuildContext context) {
    final theme = Theme.of(context);
    return theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
  }

  /// Creates consistent tile title text style
  static TextStyle? tileTitleStyle(BuildContext context) {
    final theme = Theme.of(context);
    return theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );
  }

  /// Creates consistent tile subtitle text style
  static TextStyle? tileSubtitleStyle(BuildContext context) {
    final theme = Theme.of(context);
    return theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
  }

  /// Creates consistent app bar style
  static AppBarTheme appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return AppBarTheme(
      backgroundColor: theme.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(
        color: theme.colorScheme.onSurface,
      ),
    );
  }

  /// Creates consistent switch theme
  static SwitchThemeData switchTheme(BuildContext context) {
    final theme = Theme.of(context);
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return theme.colorScheme.primary;
        }
        return theme.colorScheme.outline;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return theme.colorScheme.primary.withValues(alpha: 0.3);
        }
        return theme.colorScheme.surfaceContainerHighest;
      }),
    );
  }

  /// Creates consistent input decoration theme
  static InputDecorationTheme inputDecorationTheme(BuildContext context) {
    final theme = Theme.of(context);
    return InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadiusM),
        borderSide: BorderSide(
          color: theme.colorScheme.outline,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadiusM),
        borderSide: BorderSide(
          color: theme.colorScheme.outline,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadiusM),
        borderSide: BorderSide(
          color: theme.colorScheme.primary,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadiusM),
        borderSide: BorderSide(
          color: theme.colorScheme.error,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadiusM),
        borderSide: BorderSide(
          color: theme.colorScheme.error,
          width: 2,
        ),
      ),
      filled: true,
      fillColor:
          theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: spacingL, vertical: spacingL),
      labelStyle: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
      errorStyle: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.error,
      ),
    );
  }
}
