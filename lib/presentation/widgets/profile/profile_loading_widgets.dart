import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Skeleton loading widgets for profile screens
class ProfileLoadingWidgets {
  /// Skeleton for personal details form
  static Widget personalDetailsFormSkeleton(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header skeleton
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          // Form fields skeleton
          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),

          // Two column fields
          Row(
            children: [
              Expanded(child: _buildTextFieldSkeleton(theme)),
              const SizedBox(width: 16),
              Expanded(child: _buildTextFieldSkeleton(theme)),
            ],
          ),
          const SizedBox(height: 16),

          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),
          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),
          _buildTextFieldSkeleton(theme, maxLines: 3),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(child: _buildTextFieldSkeleton(theme)),
              const SizedBox(width: 16),
              Expanded(child: _buildTextFieldSkeleton(theme)),
            ],
          ),
          const SizedBox(height: 32),

          // Second section
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),
          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),
          _buildTextFieldSkeleton(theme),
          const SizedBox(height: 16),
          _buildTextFieldSkeleton(theme),
        ],
      ),
    );
  }

  /// Skeleton for notification settings list
  static Widget notificationSettingsListSkeleton(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          // Notification tiles
          ...List.generate(
              3,
              (index) => Column(
                    children: [
                      _buildNotificationTileSkeleton(theme),
                      const SizedBox(height: 12),
                    ],
                  )),

          const SizedBox(height: 32),

          // Another section
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          ...List.generate(
              3,
              (index) => Column(
                    children: [
                      _buildNotificationTileSkeleton(theme),
                      const SizedBox(height: 12),
                    ],
                  )),
        ],
      ),
    );
  }

  /// Skeleton for privacy settings list
  static Widget privacySettingsListSkeleton(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          // Privacy card skeleton
          _buildPrivacyCardSkeleton(theme),

          const SizedBox(height: 32),

          // Another section
          _buildSectionHeaderSkeleton(theme),
          const SizedBox(height: 16),

          _buildPrivacyCardSkeleton(theme),
        ],
      ),
    );
  }

  /// Skeleton for about screen content
  static Widget aboutScreenSkeleton(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App header skeleton
          Center(
            child: Column(
              children: [
                _buildShimmerBox(theme,
                    width: 100, height: 100, borderRadius: 20),
                const SizedBox(height: 16),
                _buildShimmerBox(theme, width: 150, height: 32),
                const SizedBox(height: 8),
                _buildShimmerBox(theme, width: 200, height: 20),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Sections
          ...List.generate(
              4,
              (index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionHeaderSkeleton(theme),
                      const SizedBox(height: 16),
                      ...List.generate(
                          3,
                          (infoIndex) => Column(
                                children: [
                                  _buildInfoTileSkeleton(theme),
                                  const SizedBox(height: 12),
                                ],
                              )),
                      const SizedBox(height: 32),
                    ],
                  )),
        ],
      ),
    );
  }

  // Helper methods for building skeleton components
  static Widget _buildSectionHeaderSkeleton(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildShimmerBox(theme, width: 180, height: 24),
        const SizedBox(height: 4),
        _buildShimmerBox(theme, width: 250, height: 16),
      ],
    );
  }

  static Widget _buildTextFieldSkeleton(ThemeData theme, {int maxLines = 1}) {
    final height = maxLines == 1 ? 56.0 : 80.0;
    return _buildShimmerBox(theme, height: height, borderRadius: 12);
  }

  static Widget _buildNotificationTileSkeleton(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          _buildShimmerBox(theme, width: 40, height: 40, borderRadius: 8),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShimmerBox(theme, width: 150, height: 16),
                const SizedBox(height: 4),
                _buildShimmerBox(theme, width: 200, height: 14),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _buildShimmerBox(theme, width: 50, height: 30, borderRadius: 15),
        ],
      ),
    );
  }

  static Widget _buildPrivacyCardSkeleton(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
        ),
      ),
      child: Column(
        children: List.generate(
            4,
            (index) => Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildShimmerBox(theme, width: 120, height: 16),
                                const SizedBox(height: 4),
                                _buildShimmerBox(theme, width: 180, height: 14),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          _buildShimmerBox(theme,
                              width: 50, height: 30, borderRadius: 15),
                        ],
                      ),
                    ),
                    if (index < 3)
                      Divider(
                        height: 1,
                        thickness: 1,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.1),
                        indent: 16,
                        endIndent: 16,
                      ),
                  ],
                )),
      ),
    );
  }

  static Widget _buildInfoTileSkeleton(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          _buildShimmerBox(theme, width: 24, height: 24, borderRadius: 4),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShimmerBox(theme, width: 100, height: 16),
                const SizedBox(height: 4),
                _buildShimmerBox(theme, width: 160, height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildShimmerBox(
    ThemeData theme, {
    double? width,
    required double height,
    double borderRadius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor:
          theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      highlightColor:
          theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.1),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
