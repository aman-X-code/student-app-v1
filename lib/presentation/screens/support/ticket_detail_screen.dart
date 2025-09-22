import 'package:flutter/material.dart';
import '../../widgets/support_ticket_card.dart'; // For the TicketStatus enum

class TicketDetailScreen extends StatelessWidget {
  final Map<String, dynamic> ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // Extracting data from the ticket map with fallbacks
    final ticketId = ticket['id'] as String? ?? 'N/A';
    final subject = ticket['subject'] as String? ?? 'No Subject';
    final status = ticket['status'] as TicketStatus? ?? TicketStatus.ongoing;
    final description = ticket['description'] as String? ?? 'No description provided.';
    
    // Get the last message from support as the resolution
    final conversation = ticket['conversation'] as List<dynamic>? ?? [];
    final resolution = conversation.isNotEmpty 
        ? (conversation.last['message'] as String? ?? 'Awaiting response.')
        : 'Awaiting response.';

    final isOngoing = status == TicketStatus.ongoing;

    return Scaffold(
      appBar: AppBar(
        title: Text('Ticket: $ticketId'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER ---
            Text(subject, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: (isOngoing ? Colors.orange : Colors.green).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isOngoing ? 'In Process' : 'Issue Resolved',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isOngoing ? Colors.orange : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(height: 40),

            // --- USER'S QUERY SECTION ---
            Text(
              'Your Query',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
            ),
            const SizedBox(height: 32),

            // --- SUPPORT RESPONSE SECTION ---
            Text(
              'Support Response',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
              ),
              child: Text(
                resolution,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
