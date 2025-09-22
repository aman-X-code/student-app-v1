import 'package:flutter/material.dart';

class TimetablePeriodCard extends StatelessWidget {
  final String time;
  final String subject;
  final String teacher;
  final IconData icon;
  final Color color;
  final bool isCurrent;

  const TimetablePeriodCard({
    super.key,
    required this.time,
    required this.subject,
    required this.teacher,
    required this.icon,
    required this.color,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCurrent
            ? color.withValues(alpha: isDark ? 0.3 : 0.15)
            : (isDark ? const Color(0xFF2C2C2C) : Colors.white),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrent
              ? color
              : (isDark ? Colors.grey.shade800 : Colors.grey.shade200),
          width: isCurrent ? 2.0 : 1.0,
        ),
        boxShadow: isDark
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          // Time Column
          SizedBox(
            width: 70,
            child: Text(
              time.replaceFirst(' ', '\n'),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isCurrent
                    ? color
                    : theme.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Vertical Divider
          Container(
            width: 3,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: color,
            ),
          ),
          const SizedBox(width: 16),
          // Details Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(icon,
                        size: 16,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                    const SizedBox(width: 8),
                    Text(
                      teacher,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
