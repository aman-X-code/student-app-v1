// dashboard_screen.dart
import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/providers/theme_provider.dart';
import '../../../core/router/app_router.dart';
import '../explore/explore_screen.dart';
import '../auth/account_switched_screen.dart';
import '../attendance/attendance_screen.dart';
import '../notifications/notification_screen.dart';
import '../../widgets/loading_indicator_screen.dart';

// Import the new widgets
import '../../widgets/announcement_card.dart';
import '../../widgets/live_update_grid_item.dart';
import '../../widgets/manage_accounts_sheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  late ConfettiController _confettiController;
  late AnimationController _contentAnimationController;
  late Map<String, String> _selectedStudent;
  int _unreadNotifications = 0;

  // Mock data for student accounts, now with avatar URLs
  final List<Map<String, String>> _students = [
    {'name': 'Pratibha', 'class': 'X B', 'avatarUrl': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=1888&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'},
    {'name': 'Aman Khanna', 'class': 'X B', 'avatarUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=1887&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'},
    {'name': 'Aryan Khanna', 'class': 'VI B', 'avatarUrl': 'https://images.unsplash.com/photo-1581803118522-7b72a50f7e9f?q=80&w=1887&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedStudent = _students.first;
    _contentAnimationController = AnimationController(vsync: this, duration: 400.ms);
    _contentAnimationController.forward();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _checkAndShowConfetti();
    _updateNotificationCount();
  }

  Future<void> _checkAndShowConfetti() async {
    final prefs = await SharedPreferences.getInstance();
    final bool shouldShow = prefs.getBool('showConfetti') ?? false;

    if (shouldShow) {
      if (mounted) {
        _confettiController.play();
      }
      await prefs.setBool('showConfetti', false);
    }
  }

  void _updateNotificationCount() {
    const unreadCount = 6;
    setState(() {
      _unreadNotifications = unreadCount;
    });
  }

  /// FIXED: safer account switch flow to avoid rendering glitches.
  Future<void> _switchAccount(Map<String, String> student) async {
    // don't switch to the same account
    if (_selectedStudent == student) return;

    // Stop confetti if playing (prevents overlay issues)
    try {
      if (_confettiController.state == ConfettiControllerState.playing) {
        _confettiController.stop();
      }
    } catch (_) {}

    // Reverse the content animation first to produce a clean UI state.
    // Pushing a new route while this animation is running can cause
    // transient rendering artifacts on some devices.
    try {
      await _contentAnimationController.reverse();
    } catch (_) {
      // ignore if controller disposed or any race conditions
    }

    if (!mounted) return;

    // update the selected student (updates header avatar/name)
    setState(() {
      _selectedStudent = student;
    });

    // give the frame a tiny moment to paint the updated selection before continuing
    // (helps avoid race conditions between Material route push and ongoing paint).
    await Future.delayed(const Duration(milliseconds: 50));

    if (!mounted) return;

    // bring UI back in
    try {
      _contentAnimationController.forward();
    } catch (_) {}

    // Now show the AccountSwitchedScreen as confirmation.
    // We await this push so control returns here after that screen is popped.
    if (!mounted) return;
    await Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => AccountSwitchedScreen(
          studentName: student['name']!,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: 300.ms,
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _confettiController.dispose();
    _contentAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardHomeScreen(
        selectedStudent: _selectedStudent,
        students: _students,
        onSwitchAccount: _switchAccount,
        contentAnimationController: _contentAnimationController,
        unreadNotifications: _unreadNotifications,
      ),
      const ExploreScreen(),
      ProfileScreen(selectedStudent: _selectedStudent),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            children: screens,
          ),
          if (_currentIndex == 0)
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  Colors.red,
                  Colors.blue,
                  Colors.green,
                  Colors.yellow,
                  Colors.orange,
                  Colors.purple,
                ],
                numberOfParticles: 30,
                gravity: 0.2,
              ),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

class DashboardHomeScreen extends StatefulWidget {
  final Map<String, String> selectedStudent;
  final List<Map<String, String>> students;
  final Future<void> Function(Map<String, String>) onSwitchAccount;
  final AnimationController contentAnimationController;
  final int unreadNotifications;

  const DashboardHomeScreen({
    super.key,
    required this.selectedStudent,
    required this.students,
    required this.onSwitchAccount,
    required this.contentAnimationController,
    required this.unreadNotifications,
  });

  @override
  State<DashboardHomeScreen> createState() => _DashboardHomeScreenState();
}

class _DashboardHomeScreenState extends State<DashboardHomeScreen> {
  final PageController _announcementController = PageController(viewportFraction: 0.9);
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
        final nextRaw = _announcementController.page ?? _announcementController.initialPage.toDouble();
        int nextPage = nextRaw.round() + 1;
        if (nextPage >= 3) {
          nextPage = 0;
        }
        _announcementController.animateToPage(
          nextPage,
          duration: 600.ms,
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

    // If user selected a student, invoke parent callback and await it.
    if (selectedStudent != null && mounted) {
      // Important: await the parent's onSwitchAccount to avoid race conditions
      await widget.onSwitchAccount(selectedStudent);
    }
  }

  void _navigateToAttendanceWithLoader() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const LoadingIndicatorScreen(),
        opaque: false,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const AttendanceScreen()),
      );
    });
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

    final announcements = [
      {
        'category': 'General',
        'title': 'ANNUAL EXAMINATIONS 2024 TIME TABLE CLASSES I TO XI',
        'date': '26 Apr \'24 • 11:11',
        'gradient': const LinearGradient(colors: [Color(0xFF007BFF), Color(0xFF00C6FF)])
      },
      {
        'category': 'Academics',
        'title': 'Parent-Teacher Meeting for Mid-Term Results',
        'date': '25 Apr \'24 • 09:30',
        'gradient': const LinearGradient(colors: [Color(0xFFff9966), Color(0xFFff5e62)])
      },
      {
        'category': 'Sports',
        'title': 'Inter-House Football Tournament Finals this Friday',
        'date': '24 Apr \'24 • 15:00',
        'gradient': const LinearGradient(colors: [Color(0xFF43e97b), Color(0xFF38f9d7)])
      },
    ];

    final liveUpdateItems = [
      {'title': 'Homework', 'icon': Icons.menu_book_rounded, 'notificationCount': 2, 'statusTag': null},
      {'title': 'Fees', 'icon': Icons.receipt_long_rounded, 'notificationCount': null, 'statusTag': const PaidTag()},
      {'title': 'Multimedia', 'icon': Icons.perm_media_rounded, 'notificationCount': 2, 'statusTag': null},
      {'title': 'Exams & Results', 'icon': Icons.school_rounded, 'notificationCount': null, 'statusTag': null},
      {'title': 'Document Vault', 'icon': Icons.folder_zip_rounded, 'notificationCount': null, 'statusTag': null},
    ];

    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          Animate(
            controller: widget.contentAnimationController,
            effects: [
              FadeEffect(duration: 300.ms, curve: Curves.easeInOut),
              SlideEffect(begin: const Offset(0, 0.05), duration: 300.ms, curve: Curves.easeInOut),
            ],
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(top: 120, bottom: 20),
              children: [
                SizedBox(
                  height: 160,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollStartNotification && notification.dragDetails != null) {
                        _carouselTimer?.cancel();
                      } else if (notification is ScrollEndNotification) {
                        _startCarouselTimer();
                      }
                      return true;
                    },
                    child: PageView.builder(
                      controller: _announcementController,
                      itemCount: announcements.length,
                      onPageChanged: (index) {
                        setState(() => _announcementIndex = index);
                      },
                      itemBuilder: (context, index) {
                        final announcement = announcements[index];
                        return AnnouncementCard(
                          category: announcement['category'] as String,
                          title: announcement['title'] as String,
                          date: announcement['date'] as String,
                          gradient: announcement['gradient'] as Gradient,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(announcements.length, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: _announcementIndex == index ? 24 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: _announcementIndex == index ? theme.colorScheme.primary : Colors.grey.shade300,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Live Updates',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: liveUpdateItems.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (context, index) {
                      final item = liveUpdateItems[index];
                      return LiveUpdateGridItem(
                        title: item['title'] as String,
                        icon: item['icon'] as IconData,
                        notificationCount: item['notificationCount'] as int?,
                        statusTag: item['statusTag'] as Widget?,
                        onTap: () {},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(28.0),
                bottomRight: Radius.circular(28.0),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.background.withOpacity(0.75),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _showManageAccountsSheet,
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: theme.colorScheme.primary.withOpacity(0.3),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                  )
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 24,
                                backgroundColor: theme.colorScheme.surface,
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundImage: CachedNetworkImageProvider(
                                    widget.selectedStudent['avatarUrl']!,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _greeting,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                                  ),
                                ),
                                Text(
                                  widget.selectedStudent['name']!,
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.calendar_month_outlined, size: 28),
                        onPressed: _navigateToAttendanceWithLoader,
                      ),
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_none_rounded, size: 28),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => const NotificationScreen()),
                              );
                            },
                          ),
                          if (widget.unreadNotifications > 0)
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                child: Text(
                                  '${widget.unreadNotifications}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PaidTag extends StatelessWidget {
  const PaidTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green, width: 1),
      ),
      child: const Text(
        'PAID',
        style: TextStyle(
          color: Colors.green,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class ProfileScreen extends ConsumerWidget {
  final Map<String, String> selectedStudent; // Accept student data

  const ProfileScreen({super.key, required this.selectedStudent});

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    if (context.mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.login,
            (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: CachedNetworkImageProvider(selectedStudent['avatarUrl']!),
              ),
              const SizedBox(height: 16),
              Text(
                selectedStudent['name']!, // Display dynamic name
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.brightness_6_rounded, color: theme.colorScheme.primary),
                          const SizedBox(width: 16),
                          const Text('Appearance', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.light),
                              child: const Text('Light'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.brightness == Brightness.light ? theme.colorScheme.primary : theme.colorScheme.surface,
                                foregroundColor: theme.brightness == Brightness.light ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark),
                              child: const Text('Dark'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.brightness == Brightness.dark ? theme.colorScheme.primary : theme.colorScheme.surface,
                                foregroundColor: theme.brightness == Brightness.dark ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                onPressed: () => _logout(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.error,
                  foregroundColor: theme.colorScheme.onError,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
