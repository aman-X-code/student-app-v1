// lib/presentation/screens/dashboard/home_screen.dart

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/dashboard_provider.dart';
import '../../../core/router/app_router.dart';
import '../multimedia/multimedia_screen.dart';
import '../notifications/notification_screen.dart';
import '../support/support_screen.dart';
import '../timetable/timetable_screen.dart';
import '../homework/homework_todo_screen.dart';
import '../calendar/calendar_screen.dart';
import '../../widgets/fees_card.dart';
import '../../widgets/exams_results_card.dart';

import '../../widgets/announcement_card.dart';
import '../../widgets/live_update_grid_item.dart';
import '../../widgets/manage_accounts_sheet.dart';
import '../../../core/utils/avatar_utils.dart';

class DashboardHomeScreen extends ConsumerStatefulWidget {
  final Map<String, String> selectedStudent;
  final List<Map<String, String>> students;
  final Future<void> Function(Map<String, String>) onSwitchAccount;
  final int unreadNotifications;

  const DashboardHomeScreen({
    super.key,
    required this.selectedStudent,
    required this.students,
    required this.onSwitchAccount,
    required this.unreadNotifications,
  });

  @override
  ConsumerState<DashboardHomeScreen> createState() =>
      _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends ConsumerState<DashboardHomeScreen> {
  final PageController _announcementController =
      PageController(viewportFraction: 0.9);
  int _announcementIndex = 0;
  String _greeting = '';
  Timer? _carouselTimer;

  @override
  void initState() {
    super.initState();
    _greeting = _getGreeting();
    _startCarouselTimer();
  }

  void _startCarouselTimer() {
    _carouselTimer?.cancel();
    _carouselTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_announcementController.hasClients) {
        final nextRaw = _announcementController.page ??
            _announcementController.initialPage.toDouble();
        int nextPage = nextRaw.round() + 1;
        final announcements = ref.read(announcementsProvider);
        if (nextPage >= announcements.length) {
          nextPage = 0;
        }
        _announcementController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'Good morning,';
    if (hour >= 12 && hour < 17) return 'Good afternoon,';
    if (hour >= 17 && hour < 21) return 'Good evening,';
    const alternativeGreetings = ['Welcome back,', 'Happy learning,'];
    return alternativeGreetings[Random().nextInt(alternativeGreetings.length)];
  }

  Future<void> _showManageAccountsSheet() async {
    final selectedStudent = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ManageAccountsSheet(
          students: widget.students,
          selectedStudent: widget.selectedStudent,
        );
      },
    );

    if (selectedStudent != null && mounted) {
      await widget.onSwitchAccount(selectedStudent);
    }
  }

  void _navigateToCalendar() {
    if (mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const CalendarScreen(),
        ),
      );
    }
  }

  void _navigateToSection(BuildContext context, String title) {
    Widget screen;
    switch (title) {
      case 'Homework':
        screen = const HomeworkTodoScreen();
        break;
      case 'Fees':
        screen = const FeesScreen();
        break;
      case 'Multimedia':
        screen = const MultimediaScreen();
        break;
      case 'Academics':
        screen = const ExamsResultsScreen();
        break;
      case 'Time Table':
        screen = const TimetableScreen();
        break;
      case 'Support':
        screen = const SupportScreen();
        break;
      default:
        return;
    }

    if (mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => screen),
      );
    }
  }

  @override
  void dispose() {
    _announcementController.dispose();
    _carouselTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final announcements = ref.watch(announcementsProvider);
    final liveUpdateItems = ref.watch(liveUpdateItemsProvider);

    return Container(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            ListView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.only(top: 120, bottom: 20),
              children: [
                SizedBox(
                  height: 160,
                  child: PageView.builder(
                    controller: _announcementController,
                    itemCount: announcements.length,
                    onPageChanged: (index) =>
                        setState(() => _announcementIndex = index),
                    itemBuilder: (context, index) {
                      final item = announcements[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.noticeDetail,
                              arguments: {
                                'id': item.id,
                                'category': item.category,
                                'title': item.title,
                                'date': item.date,
                                'content': item.content,
                              },
                            );
                          },
                          child: AnnouncementCard(
                            category: item.category,
                            title: item.title,
                            date: item.date,
                            iconAsset: item.iconAsset,
                            isPast: false,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(announcements.length, (index) {
                    final isActive = _announcementIndex == index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: isActive ? 24 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isActive
                            ? (isDarkMode ? Colors.white : Colors.black87)
                            : (isDarkMode
                                ? Colors.white.withValues(alpha: 0.2)
                                : Colors.grey.shade300),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Live Updates',
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: liveUpdateItems.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 36,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      final item = liveUpdateItems[index];
                      return LiveUpdateGridItem(
                        title: item.title,
                        iconAsset: item.iconAsset,
                        notificationCount: item.notificationCount,
                        statusTag: item.statusTag,
                        onTap: () => _navigateToSection(context, item.title),
                      );
                    },
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                decoration: BoxDecoration(
                  // --- FIX: Changed color to match the main background ---
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(28.0),
                    bottomRight: Radius.circular(28.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _showManageAccountsSheet,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AvatarUtils.buildGenderAvatarWithImageAsset(
                            studentName: widget.selectedStudent['name']!,
                            radius: 24,
                            backgroundColor: theme.scaffoldBackgroundColor,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _greeting,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                widget.selectedStudent['name']!,
                                style: theme.textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.calendar_month,
                          size: 28, color: theme.colorScheme.onSurface),
                      onPressed: _navigateToCalendar,
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.notifications_rounded, size: 28),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) =>
                                    const NotificationScreen()),
                          ),
                        ),
                        if (widget.unreadNotifications > 0)
                          Positioned(
                            right: 14,
                            top: 14,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
