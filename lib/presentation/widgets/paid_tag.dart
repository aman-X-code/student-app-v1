// lib/presentation/widgets/paid_tag.dart

import 'package:flutter/material.dart';

class PaidTag extends StatelessWidget {
  const PaidTag({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.green.withValues(alpha: 0.9)
            : Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: isDarkMode ? null : Border.all(color: Colors.green, width: 1),
      ),
      child: Text(
        'PAID',
        style: TextStyle(
          color: isDarkMode ? Colors.white : Colors.green,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
