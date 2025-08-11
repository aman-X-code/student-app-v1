import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Added for checking login status
import '../../../core/router/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Checks the login status and navigates to the appropriate screen
  Future<void> _checkLoginStatus() async {
    // Wait for 3 seconds to show the splash screen
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (mounted) {
      if (isLoggedIn) {
        // If logged in, go to the dashboard
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      } else {
        // If not logged in, go to the login screen
        Navigator.of(context).pushReplacementNamed(AppRouter.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 150, // Reduced logo size
          height: 150, // Reduced logo size
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/school_logo.png'),
              fit: BoxFit.contain,
            ),
          ),
        )
            .animate()
            .scale(delay: 200.ms, duration: 800.ms, curve: Curves.elasticOut)
            .fade(delay: 200.ms, duration: 600.ms),
      ),
    );
  }
}
