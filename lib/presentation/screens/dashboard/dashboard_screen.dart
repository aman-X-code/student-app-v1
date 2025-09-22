// lib/presentation/screens/dashboard/dashboard_screen.dart

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_app/presentation/screens/auth/account_switched_screen.dart';
import 'package:student_app/presentation/screens/dashboard/home_screen.dart';
import 'package:student_app/presentation/screens/dashboard/profile_screen.dart';
import 'package:student_app/presentation/screens/explore/explore_screen.dart';

class DashboardScreen extends StatefulWidget {
  final bool playConfettiOnStart;

  const DashboardScreen({super.key, this.playConfettiOnStart = false});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final PageController _pageController = PageController();
  late ConfettiController _confettiController;
  int _currentIndex = 0;

  Map<String, String> _selectedStudent = {
    'name': 'Pratibha',
    'class': 'X B',
    'avatarUrl':
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=1888&auto=format&fit=crop&ixlib-rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
  };
  int _unreadNotifications = 0;

  final List<Map<String, String>> _students = [
    {
      'name': 'Pratibha',
      'class': 'X B',
      'avatarUrl': 'assets/images/female.png'
    },
    {
      'name': 'Aman Khanna',
      'class': 'X B',
      'avatarUrl': 'assets/images/male.png'
    },
    {
      'name': 'Aryan Khanna',
      'class': 'VI B',
      'avatarUrl': 'assets/images/male.png'
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadSelectedStudent();

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));

    if (widget.playConfettiOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _confettiController.play();
      });
    } else {
      _checkAndShowConfetti();
    }
    _updateNotificationCount();
    _requestStoragePermissionOnStartup();
  }

  Future<void> _requestStoragePermissionOnStartup() async {
    var status = await Permission.storage.status;
    if (status.isDenied) {
      await Permission.storage.request();
    }
  }

  Future<void> _loadSelectedStudent() async {
    final prefs = await SharedPreferences.getInstance();
    final selectedName = prefs.getString('selectedAccountName');
    final selectedClass = prefs.getString('selectedAccountClass');
    final selectedAvatarUrl = prefs.getString('selectedAccountAvatarUrl');

    if (selectedName != null &&
        selectedClass != null &&
        selectedAvatarUrl != null) {
      final matchingStudent = _students.firstWhere(
        (student) => student['name'] == selectedName,
        orElse: () => {
          'name': selectedName,
          'class': selectedClass,
          'avatarUrl': selectedAvatarUrl
        },
      );
      if (mounted) setState(() => _selectedStudent = matchingStudent);
    } else {
      if (mounted) setState(() => _selectedStudent = _students.first);
    }
  }

  Future<void> _checkAndShowConfetti() async {
    final prefs = await SharedPreferences.getInstance();
    final bool shouldShow = prefs.getBool('showConfetti') ?? false;

    if (shouldShow) {
      if (mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _confettiController.play();
        });
      }
      await prefs.setBool('showConfetti', false);
    }
  }

  void _updateNotificationCount() {
    setState(() => _unreadNotifications = 6);
  }

  Future<void> _switchAccount(Map<String, String> student) async {
    if (_selectedStudent == student) return;
    if (_confettiController.state == ConfettiControllerState.playing) {
      _confettiController.stop();
    }
    if (!mounted) return;
    setState(() => _selectedStudent = student);
    await Future.delayed(const Duration(milliseconds: 50));
    if (!mounted) return;
    await Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
            AccountSwitchedScreen(studentName: student['name']!),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconAndTextColor =
        theme.brightness == Brightness.dark ? Colors.white : Colors.black87;

    // --- FIX: The conflicting code that set the nav bar color has been removed ---
    // The color is now handled globally and correctly in main.dart
    // --- END OF FIX ---

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      bottomNavigationBar: Theme(
        data: theme.copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          navigationBarTheme: NavigationBarThemeData(
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return TextStyle(
                    color: iconAndTextColor, fontWeight: FontWeight.bold);
              }
              return TextStyle(color: iconAndTextColor.withValues(alpha: 0.7));
            }),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return IconThemeData(color: iconAndTextColor, size: 24);
              }
              return IconThemeData(
                  color: iconAndTextColor.withValues(alpha: 0.7), size: 24);
            }),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
            _pageController.jumpToPage(index);
          },
          indicatorColor: Colors.blue.withValues(alpha: 0.15),
          indicatorShape: const StadiumBorder(),
          backgroundColor: theme.scaffoldBackgroundColor,
          height: 70,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const ClampingScrollPhysics(),
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            children: [
              DashboardHomeScreen(
                selectedStudent: _selectedStudent,
                students: _students,
                onSwitchAccount: _switchAccount,
                unreadNotifications: _unreadNotifications,
              ),
              const ExploreScreen(),
              ProfileScreen(
                selectedStudent: _selectedStudent,
                students: _students,
                onSwitchAccount: _switchAccount,
              ),
            ],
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
    );
  }
}
