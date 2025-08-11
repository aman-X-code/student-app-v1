import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AccountSwitchedScreen extends StatefulWidget {
  final String studentName;

  const AccountSwitchedScreen({
    super.key,
    required this.studentName,
  });

  @override
  State<AccountSwitchedScreen> createState() => _AccountSwitchedScreenState();
}

class _AccountSwitchedScreenState extends State<AccountSwitchedScreen> {
  @override
  void initState() {
    super.initState();
    // After a delay, automatically close this screen
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.primary,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 60,
              ),
            )
                .animate()
                .scale(
              delay: 200.ms,
              duration: 500.ms,
              curve: Curves.elasticOut,
            )
                .then(delay: 200.ms)
                .shimmer(duration: 800.ms),

            const SizedBox(height: 24),

            Text(
              'Switched to ${widget.studentName}',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            )
                .animate()
                .fade(delay: 500.ms, duration: 500.ms)
                .slideY(begin: 0.5, duration: 500.ms, curve: Curves.easeOutCubic),
          ],
        ),
      ),
    );
  }
}
