import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/router/app_router.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen>
    with TickerProviderStateMixin {
  late final AnimationController _lottieController;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);

    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Add a small delay after animation finishes before navigating
        Future.delayed(const Duration(milliseconds: 500), () {
          _navigateToDashboard();
        });
      }
    });
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  void _navigateToDashboard() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('showConfetti', false);

    if (mounted) {
      Navigator.of(context).pushReplacementNamed(
        AppRouter.dashboard,
        arguments: {
          'fromSuccess': true,
          'playConfetti': false,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/animations/success_animation.json',
              controller: _lottieController,
              onLoaded: (composition) {
                _lottieController
                  ..duration = composition.duration
                  ..forward();
              },
              width: 400,
              height: 400,
              // --- FIX: The invalid 'delegates' parameter has been removed ---
            ),
            const SizedBox(height: 24),
            Text(
              'Successfully Verified!',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            )
                .animate()
                .fade(delay: 300.ms, duration: 600.ms)
                .slideY(begin: 0.5, duration: 600.ms, curve: Curves.easeOutCubic),
          ],
        ),
      ),
    );
  }
}