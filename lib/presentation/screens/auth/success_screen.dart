import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../core/router/app_router.dart';

/// Success screen displayed after successful login/authentication
///
/// Features:
/// - Lottie animation with performance optimizations for low-end devices
/// - Auto-navigation to dashboard after animation completes
/// - Backup timer ensures navigation even if animation fails
///
/// Performance Optimizations:
/// - Uses frameRate.max for optimal performance
/// - addRepaintBoundary isolates animation repaints
/// - filterQuality.low reduces GPU load on older devices
/// - Backup navigation timer prevents getting stuck

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen>
    with TickerProviderStateMixin {
  late final AnimationController _lottieController;
  Timer? _backupTimer;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);

    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Cancel backup timer if animation completes normally
        _backupTimer?.cancel();
        // Wait a bit after animation completes, then navigate
        Future.delayed(const Duration(milliseconds: 400), () {
          if (mounted) {
            _navigateToDashboard();
          }
        });
      }
    });

    // Backup timer to ensure navigation happens even if animation fails
    _backupTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        _navigateToDashboard();
      }
    });
  }

  @override
  void dispose() {
    _backupTimer?.cancel();
    _lottieController.dispose();
    super.dispose();
  }

  void _navigateToDashboard() async {
    // Double-check that widget is still mounted before navigation
    if (!mounted) return;

    try {
      if (mounted) {
        // Simple navigation without custom transitions for better performance
        Navigator.of(context).pushReplacementNamed(
          AppRouter.dashboard,
          arguments: {
            'fromSuccess': true,
          },
        );
      }
    } catch (e) {
      // Handle any navigation errors gracefully
      if (kDebugMode) {
        developer.log('[ERROR] Navigation error: $e', name: 'SuccessScreen');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Calculate responsive dimensions
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;
            final animationSize = (screenWidth * 0.85).clamp(300.0, 450.0);

            return Center(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: screenHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Lottie.asset(
                          'assets/animations/success_animation.zip',
                          controller: _lottieController,
                          onLoaded: (composition) {
                            _lottieController
                              ..duration = composition.duration
                              ..forward();
                          },
                          width: animationSize,
                          height: animationSize,
                          fit: BoxFit.contain,
                          // Performance optimizations for low-end devices
                          frameRate: FrameRate.composition,
                          addRepaintBoundary: true,
                          filterQuality: FilterQuality.medium,
                          // Disable expensive optimizations that can cause lag
                          renderCache: RenderCache.drawingCommands,
                          // Background loading prevents UI blocking
                          backgroundLoading: true,
                          // Optimize decoder for better performance
                          options: LottieOptions(
                            enableMergePaths: false,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Text(
                            'Successfully Verified!',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
