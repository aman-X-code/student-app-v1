import 'package:flutter/material.dart';

class AnnouncementCard extends StatelessWidget {
  final String category;
  final String title;
  final String date;
  final String iconAsset;
  final bool isPast; // Added isPast property

  const AnnouncementCard({
    super.key,
    required this.category,
    required this.title,
    required this.date,
    required this.iconAsset,
    this.isPast = false, // Updated constructor, defaults to false
  });

  // Helper method to get bright, vibrant colors for each category
  Color _getCategoryLineColor(String category) {
    switch (category) {
      case 'Academics':
        return const Color(0xFF4F46E5); // Bright indigo
      case 'Sports':
        return const Color(0xFF10B981); // Bright emerald green
      case 'Event':
        return const Color(0xFF8B5CF6); // Bright purple
      case 'Competition':
        return const Color(0xFFF59E0B); // Bright amber/orange
      case 'General':
      default:
        return const Color(0xFF3B82F6); // Bright blue
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final categoryLineColor = _getCategoryLineColor(category);

    final cardBackground = isPast
        ? (isDarkMode ? Colors.grey.shade800 : Colors.grey.shade300)
        : null;

    final cardGradient = isPast
        ? null
        : LinearGradient(
            colors: [Colors.blue.shade400, Colors.cyan.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    final textColor =
        isPast ? (isDarkMode ? Colors.white70 : Colors.black54) : Colors.white;

    return Container(
      height: 180,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBackground,
        gradient: cardGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      // --- THIS IS THE FIX ---
      // Replaced Stack with a Column and arranged content to prevent overlap.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween, // Pushes content to top and bottom
        children: [
          // Top Row: Clean Icon and Category with Underline
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Larger Icon Container with proper sizing
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isPast
                      ? Colors.black12
                      : Colors.white.withValues(alpha: 0.95),
                  shape: BoxShape.circle,
                  boxShadow: isPast
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset(
                    iconAsset,
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.campaign_rounded,
                        color: isPast ? textColor : categoryLineColor,
                        size: 24,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Clean Category with Underline (like your cards)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Bottom Row: Title and Date
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.end, // Align items to the bottom
            children: [
              // Title takes up available space
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8), // Spacing between title and date
              // Date Tag
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  date,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
