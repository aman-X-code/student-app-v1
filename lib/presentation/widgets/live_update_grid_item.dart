import 'package:flutter/material.dart';

class LiveUpdateGridItem extends StatelessWidget {
  final String title;
  final IconData? icon;
  final String? iconAsset;
  final int? notificationCount;
  final Widget? statusTag;
  final VoidCallback onTap;

  const LiveUpdateGridItem({
    super.key,
    required this.title,
    this.icon,
    this.iconAsset,
    this.notificationCount,
    this.statusTag,
    required this.onTap,
  }) : assert(icon != null || iconAsset != null,
            'Either icon or iconAsset must be provided.');

  Color _getAccentColor(String title, bool isDark) {
    switch (title) {
      case 'Homework':
        return isDark ? const Color(0xFF8B5CF6) : const Color(0xFF7C3AED);
      case 'Fees':
        return isDark ? const Color(0xFF10B981) : const Color(0xFF059669);
      case 'Multimedia':
        return isDark ? const Color(0xFFFC6331) : const Color(0xFFFF581B);
      case 'Academics':
        return isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706);
      case 'Time Table':
        return isDark ? const Color(0xFFDB48EF) : const Color(0xFFD21FE6);
      case 'Support':
        return isDark ? const Color(0xFF06B6D4) : const Color(0xFF0891B2);
      default:
        return isDark ? const Color(0xFF0EA5E9) : const Color(0xFF0284C7);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final bool hasNotification =
        notificationCount != null && notificationCount! > 0;

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(28.0),
      shadowColor: Colors.black.withValues(alpha: 0.1),
      elevation: 4.0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28.0),
        splashColor: _getAccentColor(title, isDarkMode).withValues(alpha: 0.1),
        highlightColor:
            _getAccentColor(title, isDarkMode).withValues(alpha: 0.05),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28.0),
            // --- FIX: Updated light mode border color ---
            border: Border.all(
              color: isDarkMode
                  ? Colors.white.withValues(alpha: 0.15)
                  : const Color(0xFFE0E0E0), // New border color for light mode
              width: 1.5,
            ),
            // --- END OF FIX ---
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _getAccentColor(title, isDarkMode)
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: iconAsset != null
                          ? Image.asset(
                              iconAsset!,
                              width: 44,
                              height: 44,
                            )
                          : Icon(
                              icon!,
                              size: 40,
                              color: _getAccentColor(title, isDarkMode),
                            ),
                    ),
                    if (hasNotification)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? const Color(0xFF0EA5E9)
                              : const Color(0xFFE0F2FE),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          notificationCount.toString(),
                          style: TextStyle(
                            color: isDarkMode
                                ? Colors.white
                                : const Color(0xFF0369A1),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    else if (statusTag != null)
                      statusTag!,
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: _getAccentColor(title, isDarkMode),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
