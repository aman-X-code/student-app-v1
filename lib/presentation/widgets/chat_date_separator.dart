import 'package:flutter/material.dart';

class ChatDateSeparator extends StatelessWidget {
  final String date;
  final String? currentDate;

  const ChatDateSeparator({
    super.key,
    required this.date,
    this.currentDate,
  });

  String _getDisplayText() {
    if (currentDate != null) {
      final today = DateTime.now();
      final messageDate = _parseDate(date);

      if (messageDate != null) {
        final difference = today.difference(messageDate).inDays;

        if (difference == 0) {
          return 'Today';
        } else if (difference == 1) {
          return 'Yesterday';
        } else {
          return date; // Return the original date format
        }
      }
    }
    return date;
  }

  DateTime? _parseDate(String dateStr) {
    try {
      // Parse date in format "25 August 2025"
      final parts = dateStr.split(' ');
      if (parts.length == 3) {
        final day = int.parse(parts[0]);
        final month = _getMonthNumber(parts[1]);
        final year = int.parse(parts[2]);

        if (month != null) {
          return DateTime(year, month, day);
        }
      }
    } catch (e) {
      // If parsing fails, return null
    }
    return null;
  }

  int? _getMonthNumber(String monthName) {
    const months = {
      'January': 1,
      'February': 2,
      'March': 3,
      'April': 4,
      'May': 5,
      'June': 6,
      'July': 7,
      'August': 8,
      'September': 9,
      'October': 10,
      'November': 11,
      'December': 12
    };
    return months[monthName];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16.0),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: const Color(0xFF13181C), // New color as requested
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Text(
            _getDisplayText(),
            style: const TextStyle(
              fontSize: 13.0,
              fontWeight:
                  FontWeight.w600, // Increased boldness from w500 to w600
              color: Color(0xFF91969A), // New color as requested
            ),
          ),
        ),
      ),
    );
  }
}
