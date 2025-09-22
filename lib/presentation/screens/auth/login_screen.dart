import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:student_app/core/utils/system_ui_helper.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  bool _isLoading = false;
  late AnimationController _themeTransitionController;
  late AnimationController _buttonPressController;
  late Animation<double> _buttonScaleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _themeTransitionController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _buttonPressController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _buttonScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonPressController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _themeTransitionController.dispose();
    _buttonPressController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Trigger theme transition animation when theme changes
    _themeTransitionController.forward();
  }

  /// Handles Google sign-in process with visual feedback and error handling
  Future<void> _handleGoogleSignIn() async {
    // Animate button press for tactile feedback
    await _buttonPressController.forward();
    await _buttonPressController.reverse();

    setState(() => _isLoading = true);

    try {
      // Simulate authentication delay
      await Future.delayed(const Duration(seconds: 2));

      // Set confetti flag for success screen
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('showConfetti', true);

      // Navigate to account selection if widget is still mounted
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRouter.accountSelection);
      }
    } catch (error) {
      // Show error message if widget is still mounted
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sign in failed: $error'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } finally {
      // Reset loading state if widget is still mounted
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    SystemUIHelper.updateSystemUI(
      navigationBarColor: theme.scaffoldBackgroundColor,
    );

    final Color welcomeColor = AppTheme.getWelcomeTextColor(context);
    final Color taglineColor = AppTheme.getTaglineColor(context);

    return Scaffold(
      body: AnimatedBuilder(
        animation: _themeTransitionController,
        builder: (context, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              // Light mode: #FAFAFA background, Dark mode: #121212 background
              color: isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA),
              gradient: isDark
                  ? const RadialGradient(
                      center: Alignment(0, -1.2),
                      radius: 1.0,
                      colors: [
                        Color(0xFF90D40D), // Green color at top
                        Color(0xFF121212), // Fade to #121212
                      ],
                      stops: [0.0, 0.8],
                    )
                  : null,
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo with simple entrance animation
                    RepaintBoundary(
                      child: Image.asset(
                        'assets/images/school_logo.png',
                        height: 80, // Slightly reduced to match Figma
                        filterQuality: FilterQuality.high,
                      ).animate().fade(duration: 400.ms),
                    ),
                    const SizedBox(height: 28), // Reduced spacing

                    // All three text lines in single RichText widget for consistent spacing
                    AnimatedBuilder(
                      animation: _themeTransitionController,
                      builder: (context, child) {
                        return RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: GoogleFonts.quicksand(
                              fontSize: 28,
                              fontWeight: FontWeight.w800, // Maximum boldness
                              letterSpacing:
                                  0.0, // No letter spacing for wider appearance
                              height: 1.2, // Tighter line height
                            ),
                            children: [
                              TextSpan(
                                text: "Welcome to\n",
                                style: TextStyle(
                                  color: welcomeColor,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              TextSpan(
                                text: "St. Theresa's College\n",
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFD6EB0C)
                                      : const Color(0xFFC7D53F),
                                  fontWeight: FontWeight
                                      .w800, // Ensure bold weight is applied
                                ),
                              ),
                              TextSpan(
                                text: "Official School App",
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFF90D40D)
                                      : const Color(0xFF97C344),
                                  fontWeight: FontWeight
                                      .w800, // Ensure bold weight is applied
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                        .animate()
                        .slideY(
                          delay: 300.ms,
                          begin: 0.3,
                          duration: 500.ms,
                          curve: Curves.easeOutCubic,
                        )
                        .fade(delay: 300.ms, duration: 400.ms),

                    const SizedBox(height: 20), // Reduced spacing

                    // Tagline with smooth theme transition - matching Figma size
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 300),
                      style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 16, // Reduced from 16 to match Figma
                            fontWeight: FontWeight.w500, // Normal weight
                            color: taglineColor,
                            height: 1.4, // Tighter line height
                            letterSpacing: 0.05,
                          ) ??
                          const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                            letterSpacing: 0.05,
                          ),
                      child: const Text(
                        "One login. Zero stress. Stay on track\nand make school life productive.",
                        textAlign: TextAlign.center,
                      ),
                    )
                        .animate()
                        .slideY(
                          delay: 700.ms,
                          begin: 0.2,
                          duration: 500.ms,
                          curve: Curves.easeOutCubic,
                        )
                        .fade(delay: 700.ms, duration: 400.ms),

                    const SizedBox(height: 40), // Reduced spacing

                    // Google Sign-In Button - adjusted size to match Figma
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32.0), // Add horizontal padding
                      child: RepaintBoundary(
                        child: AnimatedBuilder(
                          animation: _buttonScaleAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _buttonScaleAnimation.value,
                              child: SizedBox(
                                width: double.infinity,
                                height: 48, // Reduced from 56 to match Figma
                                child: ElevatedButton.icon(
                                  onPressed:
                                      _isLoading ? null : _handleGoogleSignIn,
                                  icon: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 300),
                                    transitionBuilder: (child, animation) {
                                      return FadeTransition(
                                        opacity: animation,
                                        child: ScaleTransition(
                                          scale: animation,
                                          child: child,
                                        ),
                                      );
                                    },
                                    child: _isLoading
                                        ? const SizedBox(
                                            key: ValueKey('loading'),
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 3.0,
                                            ),
                                          )
                                        : SizedBox(
                                            key: const ValueKey('google_logo'),
                                            width: 24,
                                            height: 24,
                                            child: Image.asset(
                                              'assets/images/G.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                  ),
                                  label: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Text(
                                      _isLoading
                                          ? 'Signing In...'
                                          : 'Continue with Google',
                                      key: ValueKey(_isLoading),
                                      style: GoogleFonts.quicksand(
                                        fontWeight: FontWeight
                                            .w700, // Bold weight to match Figma
                                        color: Colors.white.withValues(
                                            alpha: 1.0), // Full opacity
                                        letterSpacing:
                                            0.0, // Normal letter spacing
                                        fontSize:
                                            16, // 16px as specified in Figma (165x20 dimensions)
                                        height:
                                            1.25, // Height of 20px for 16px font (20/16 = 1.25)
                                      ),
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2866EB),
                                    foregroundColor: Colors.white,
                                    disabledBackgroundColor:
                                        const Color(0xFF2866EB)
                                            .withValues(alpha: 0.7),
                                    disabledForegroundColor:
                                        Colors.white.withValues(alpha: 0.8),
                                    elevation:
                                        _isLoading ? 2 : 3, // Reduced elevation
                                    shadowColor: const Color(0xFF2866EB)
                                        .withValues(alpha: 0.3),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          24), // More rounded to match Figma
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20, // Reduced padding
                                      vertical:
                                          14, // Increased vertical padding for better text centering
                                    ),
                                    minimumSize: const Size(double.infinity,
                                        52), // Increased height to accommodate bold text
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                            .animate()
                            .slideY(
                              delay: 900.ms,
                              begin: 0.5,
                              duration: 600.ms,
                              curve: Curves.easeOutCubic,
                            )
                            .fade(delay: 900.ms, duration: 400.ms)
                            .shimmer(
                              delay: 1500.ms,
                              duration: 1000.ms,
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
