import 'package:flutter/material.dart';
import 'package:student_app/presentation/widgets/timetable_period_card.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock data for the timetable
  final Map<String, List<Map<String, dynamic>>> timetableData = {
    'Mon': [
      {
        'time': '08:00 AM',
        'subject': 'Mathematics',
        'teacher': 'Mrs. Davis',
        'icon': Icons.calculate_rounded,
        'color': Colors.blue.shade400,
      },
      {
        'time': '09:00 AM',
        'subject': 'Physics',
        'teacher': 'Mr. Smith',
        'icon': Icons.science_outlined,
        'color': Colors.purple.shade400,
      },
      {
        'time': '10:00 AM',
        'subject': 'History',
        'teacher': 'Ms. Jones',
        'icon': Icons.menu_book_rounded,
        'color': Colors.brown.shade400,
      },
      {
        'time': '11:00 AM',
        'subject': 'Break',
        'teacher': 'Recess',
        'icon': Icons.free_breakfast,
        'color': Colors.grey.shade400,
      },
      {
        'time': '12:00 PM',
        'subject': 'English',
        'teacher': 'Mr. Brown',
        'icon': Icons.translate_rounded,
        'color': Colors.red.shade400,
      },
      {
        'time': '01:00 PM',
        'subject': 'Biology',
        'teacher': 'Mrs. Wilson',
        'icon': Icons.biotech_rounded,
        'color': Colors.green.shade400,
      },
    ],
    'Tue': [
      {
        'time': '08:00 AM',
        'subject': 'Biology',
        'teacher': 'Mrs. Wilson',
        'icon': Icons.biotech_rounded,
        'color': Colors.green.shade400,
      },
      {
        'time': '09:00 AM',
        'subject': 'English',
        'teacher': 'Mr. Brown',
        'icon': Icons.translate_rounded,
        'color': Colors.red.shade400,
      },
      {
        'time': '10:00 AM',
        'subject': 'Mathematics',
        'teacher': 'Mrs. Davis',
        'icon': Icons.calculate_rounded,
        'color': Colors.blue.shade400,
      },
      {
        'time': '11:00 AM',
        'subject': 'Break',
        'teacher': 'Recess',
        'icon': Icons.free_breakfast,
        'color': Colors.grey.shade400,
      },
      {
        'time': '12:00 PM',
        'subject': 'Physics',
        'teacher': 'Mr. Smith',
        'icon': Icons.science_outlined,
        'color': Colors.purple.shade400,
      },
      {
        'time': '01:00 PM',
        'subject': 'History',
        'teacher': 'Ms. Jones',
        'icon': Icons.menu_book_rounded,
        'color': Colors.brown.shade400,
      },
    ],
    'Wed': [
      {
        'time': '08:00 AM',
        'subject': 'History',
        'teacher': 'Ms. Jones',
        'icon': Icons.menu_book_rounded,
        'color': Colors.brown.shade400,
      },
      {
        'time': '09:00 AM',
        'subject': 'Mathematics',
        'teacher': 'Mrs. Davis',
        'icon': Icons.calculate_rounded,
        'color': Colors.blue.shade400,
      },
      {
        'time': '10:00 AM',
        'subject': 'Physics',
        'teacher': 'Mr. Smith',
        'icon': Icons.science_outlined,
        'color': Colors.purple.shade400,
      },
      {
        'time': '11:00 AM',
        'subject': 'Break',
        'teacher': 'Recess',
        'icon': Icons.free_breakfast,
        'color': Colors.grey.shade400,
      },
      {
        'time': '12:00 PM',
        'subject': 'Biology',
        'teacher': 'Mrs. Wilson',
        'icon': Icons.biotech_rounded,
        'color': Colors.green.shade400,
      },
      {
        'time': '01:00 PM',
        'subject': 'English',
        'teacher': 'Mr. Brown',
        'icon': Icons.translate_rounded,
        'color': Colors.red.shade400,
      },
    ],
    'Thu': [
      {
        'time': '08:00 AM',
        'subject': 'English',
        'teacher': 'Mr. Brown',
        'icon': Icons.translate_rounded,
        'color': Colors.red.shade400,
      },
      {
        'time': '09:00 AM',
        'subject': 'Biology',
        'teacher': 'Mrs. Wilson',
        'icon': Icons.biotech_rounded,
        'color': Colors.green.shade400,
      },
      {
        'time': '10:00 AM',
        'subject': 'History',
        'teacher': 'Ms. Jones',
        'icon': Icons.menu_book_rounded,
        'color': Colors.brown.shade400,
      },
      {
        'time': '11:00 AM',
        'subject': 'Break',
        'teacher': 'Recess',
        'icon': Icons.free_breakfast,
        'color': Colors.grey.shade400,
      },
      {
        'time': '12:00 PM',
        'subject': 'Mathematics',
        'teacher': 'Mrs. Davis',
        'icon': Icons.calculate_rounded,
        'color': Colors.blue.shade400,
      },
      {
        'time': '01:00 PM',
        'subject': 'Physics',
        'teacher': 'Mr. Smith',
        'icon': Icons.science_outlined,
        'color': Colors.purple.shade400,
      },
    ],
    'Fri': [
      {
        'time': '08:00 AM',
        'subject': 'Physics',
        'teacher': 'Mr. Smith',
        'icon': Icons.science_outlined,
        'color': Colors.purple.shade400,
      },
      {
        'time': '09:00 AM',
        'subject': 'History',
        'teacher': 'Ms. Jones',
        'icon': Icons.menu_book_rounded,
        'color': Colors.brown.shade400,
      },
      {
        'time': '10:00 AM',
        'subject': 'English',
        'teacher': 'Mr. Brown',
        'icon': Icons.translate_rounded,
        'color': Colors.red.shade400,
      },
      {
        'time': '11:00 AM',
        'subject': 'Break',
        'teacher': 'Recess',
        'icon': Icons.free_breakfast,
        'color': Colors.grey.shade400,
      },
      {
        'time': '12:00 PM',
        'subject': 'Biology',
        'teacher': 'Mrs. Wilson',
        'icon': Icons.biotech_rounded,
        'color': Colors.green.shade400,
      },
      {
        'time': '01:00 PM',
        'subject': 'Mathematics',
        'teacher': 'Mrs. Davis',
        'icon': Icons.calculate_rounded,
        'color': Colors.blue.shade400,
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    int initialIndex = DateTime.now().weekday - 1;
    if (initialIndex < 0 || initialIndex > 4) {
      initialIndex = 0;
    }
    _tabController =
        TabController(length: 5, vsync: this, initialIndex: initialIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _isCurrentPeriod(String time) {
    final now = DateTime.now();
    final hour = now.hour;
    final periodHour = int.tryParse(time.substring(0, 2)) ?? -1;
    return hour == periodHour;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Time Table'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          // --- THIS IS THE FIX ---
          // The indicatorColor is now set to the theme's primary color,
          // which restores the underline indicator.
          indicatorColor: theme.colorScheme.primary,
          dividerColor: Colors.transparent,
          // --- END OF FIX ---
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor:
              theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          tabs: days.map((day) => Tab(text: day)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: days.map((day) {
          final periods = timetableData[day]!;
          return ListView.separated(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: periods.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final period = periods[index];
              return TimetablePeriodCard(
                time: period['time'],
                subject: period['subject'],
                teacher: period['teacher'],
                icon: period['icon'],
                color: period['color'],
                isCurrent: _isCurrentPeriod(period['time']),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
