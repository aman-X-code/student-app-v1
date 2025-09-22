import 'package:flutter/material.dart';

class NoticeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> announcement;

  const NoticeDetailScreen({super.key, required this.announcement});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = announcement['title'] as String? ?? 'No Title';
    final category = announcement['category'] as String? ?? 'General';
    final date = announcement['date'] as String? ?? '';
    final content =
        announcement['content'] as String? ?? 'No content available.';

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 14,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                const SizedBox(width: 8),
                Text(
                  date,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Divider(color: theme.dividerColor),
            const SizedBox(height: 24),

            // Main Content
            Text(
              content,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.6, // Improves readability
              ),
            ),
          ],
        ),
      ),
    );
  }
}
