import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:student_app/core/router/app_router.dart';
import 'package:student_app/presentation/widgets/announcement_card.dart';

class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  // Helper function to get icon asset based on category
  String _getIconAsset(String category) {
    switch (category) {
      case 'Academics':
        return 'assets/icons/academics.png';
      case 'Sports':
        return 'assets/icons/sports.png';
      case 'Event':
        return 'assets/icons/general.png'; // Using general icon for events
      case 'Competition':
        return 'assets/icons/competition.png';
      case 'General':
      default:
        return 'assets/icons/general.png';
    }
  }

  // Helper function to check if a date string is in the past.
  bool _isPast(String dateStr) {
    try {
      final datePart = dateStr.split('•')[0].trim();
      final announcementDate = DateFormat("dd MMM ''yy").parse(datePart);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      return announcementDate.isBefore(today);
    } catch (e) {
      return false;
    }
  }

  // Helper function to check if a date string is in the future.
  bool _isFuture(String dateStr) {
    try {
      final datePart = dateStr.split('•')[0].trim();
      final announcementDate = DateFormat("dd MMM ''yy").parse(datePart);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      return announcementDate.isAfter(today);
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final allAnnouncements = [
      {
        'id': 'gen003',
        'category': 'Academics',
        'title': 'Mid-Term Exam Schedule Released',
        'date': '20 Aug \'25 • 11:00',
        'content':
            'The schedule for the upcoming mid-term examinations has been released. Please find the detailed timetable in the documents section.',
      },
      {
        'id': 'spt002',
        'category': 'Sports',
        'title': 'Inter-House Basketball Tournament Sign-ups',
        'date': '19 Aug \'25 • 09:00',
        'content':
            'Sign-ups for the Inter-House Basketball Tournament are now open for all students from Class VI to XII. Please register with your house captain.',
      },
      {
        'id': 'gen001',
        'category': 'General',
        'title': 'Annual Examinations 2024 Time Table',
        'date': '26 Apr \'24 • 11:11',
        'content':
            'Dear Students and Parents,\n\nThe time table for the Annual Examinations 2024 for classes I to XI has been released...',
      },
      {
        'id': 'acd001',
        'category': 'Academics',
        'title': 'Parent-Teacher Meeting for 2024 Mid-Term Results',
        'date': '25 Apr \'24 • 09:30',
        'content':
            'A Parent-Teacher Meeting was scheduled to discuss the mid-term results and student performance.',
      },
      {
        'id': 'gen002',
        'category': 'Event',
        'title': 'Upcoming Annual Science Fair',
        'date': '30 Oct \'25 • 10:00',
        'content': 'Submissions for the Annual Science Fair are now open...',
      },
      {
        'id': 'comp001',
        'category': 'Competition',
        'title': 'National Science Olympiad Registration',
        'date': '22 Aug \'25 • 15:30',
        'content':
            'Registration for the National Science Olympiad is now open. Students from Class IX to XII can participate. Last date for registration is August 30th.',
      }
    ];

    final displayedAnnouncements = allAnnouncements.where((announcement) {
      return !_isFuture(announcement['date'] as String);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice Board'),
      ),
      body: ListView.builder(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        itemCount: displayedAnnouncements.length,
        itemBuilder: (context, index) {
          final announcement = displayedAnnouncements[index];

          final bool isPastAnnouncement =
              _isPast(announcement['date'] as String);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouter.noticeDetail,
                  arguments: announcement,
                );
              },
              // --- THIS IS THE FIX ---
              // The 'color' property has been removed from the constructor call.
              // The card now handles its own gradient background.
              // A new 'isPast' property is added to handle the greyed-out state.
              child: AnnouncementCard(
                category: announcement['category'] as String,
                title: announcement['title'] as String,
                date: announcement['date'] as String,
                iconAsset: _getIconAsset(announcement['category'] as String),
                isPast: isPastAnnouncement,
              ),
            ),
          );
        },
      ),
    );
  }
}
