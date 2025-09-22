// lib/core/providers/dashboard_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard_models.dart';
import '../../presentation/widgets/paid_tag.dart'; // The corrected import path

final announcementsProvider = Provider<List<Announcement>>((ref) {
  return [
    const Announcement(
      id: 'gen003',
      category: 'Academics',
      title: 'Mid-Term Exam Schedule Released',
      date: '20 Aug \'25 • 11:00',
      content:
          'The schedule for the upcoming mid-term examinations has been released. Please find the detailed timetable in the documents section.',
      iconAsset: 'assets/icons/academics.png',
    ),
    const Announcement(
      id: 'spt002',
      category: 'Sports',
      title: 'Inter-House Basketball Tournament Sign-ups',
      date: '19 Aug \'25 • 09:00',
      content:
          'Sign-ups for the Inter-House Basketball Tournament are now open for all students from Class VI to XII. Please register with your house captain.',
      iconAsset: 'assets/icons/sports.png',
    ),
    const Announcement(
      id: 'gen001',
      category: 'General',
      title: 'School Re-opening Notice',
      date: '18 Aug \'25 • 14:00',
      content:
          'The school will re-open on Monday, August 25th, 2025, after the summer break. All students are expected to attend.',
      iconAsset: 'assets/icons/general.png',
    ),
    const Announcement(
      id: 'comp001',
      category: 'Competition',
      title: 'National Science Olympiad Registration',
      date: '22 Aug \'25 • 15:30',
      content:
          'Registration for the National Science Olympiad is now open. Students from Class IX to XII can participate. Last date for registration is August 30th.',
      iconAsset: 'assets/icons/competition.png',
    ),
  ];
});

final liveUpdateItemsProvider = Provider<List<LiveUpdateItem>>((ref) {
  return [
    const LiveUpdateItem(
      title: 'Homework',
      iconAsset: 'assets/icons/homework.png',
      notificationCount: 2,
    ),
    const LiveUpdateItem(
      title: 'Fees',
      iconAsset: 'assets/icons/fees.png',
      statusTag: PaidTag(), // This will now work correctly
    ),
    const LiveUpdateItem(
      title: 'Multimedia',
      iconAsset: 'assets/icons/multimedia.png',
      notificationCount: 2,
    ),
    const LiveUpdateItem(
      title: 'Academics',
      iconAsset: 'assets/icons/exams.png',
    ),
    const LiveUpdateItem(
      title: 'Time Table',
      iconAsset: 'assets/icons/timtable1.png',
    ),
    const LiveUpdateItem(
      title: 'Support',
      iconAsset: 'assets/icons/support.png',
    ),
  ];
});
