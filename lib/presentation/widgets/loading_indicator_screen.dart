import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoadingIndicatorScreen extends StatefulWidget {
  const LoadingIndicatorScreen({super.key});

  @override
  State<LoadingIndicatorScreen> createState() => _LoadingIndicatorScreenState();
}

class _LoadingIndicatorScreenState extends State<LoadingIndicatorScreen> with TickerProviderStateMixin {
  late final AnimationController _controller1;
  late final AnimationController _controller2;
  String _quote = '';

  final List<String> _quotes = [
    "Relax, we won’t mark you absent for this wait.",
    "Calendar is thinking… unlike you at 8 AM lectures.",
    "Don’t worry, your attendance is still low.",
    "Your events are more packed than your lunchbox.",
    "Loading your busy social life... or your classes.",
    "Trying to find your attendance... it’s hiding.",
    "One moment… we're checking if you even showed up.",
    "Rewinding to the last time you were on time...",
    "Every class you attend is an investment in your future.",
    "Show up. Work hard. Repeat.",
    "Calendars don’t lie — but they can motivate.",
    "Uncovering your academic mysteries…",
  ];

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
    _controller2 = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _quote = _quotes[Random().nextInt(_quotes.length)];
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dual rotating loaders
            SizedBox(
              width: 80,
              height: 80,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  RotationTransition(
                    turns: _controller1,
                    child: const CircularProgressIndicator(
                      strokeWidth: 5,
                      valueColor: AlwaysStoppedAnimation(Colors.redAccent),
                    ),
                  ),
                  RotationTransition(
                    turns: _controller2,
                    child: CircularProgressIndicator(
                      strokeWidth: 5,
                      valueColor: AlwaysStoppedAnimation(Colors.grey.shade300),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Random quote
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                _quote,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ).animate().fade(delay: 300.ms, duration: 500.ms),
            ),
          ],
        ),
      ),
    );
  }
}
