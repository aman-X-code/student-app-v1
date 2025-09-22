import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/router/app_router.dart';
import '../../../core/services/display_config_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeAppAndNavigate();
  }

  void _configureSystemUI() {
    // Ensure system UI matches the splash screen theme
    final isDark = Theme.of(context).brightness == Brightness.dark;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor:
            isDark ? const Color(0xFF121212) : Colors.white,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
      ),
    );
  }

  // This function now handles initialization and navigation.
  Future<void> _initializeAppAndNavigate() async {
    // These tasks will now run in the background while the splash is visible.
    final initializationFutures = [
      Hive.initFlutter(),
      DisplayConfigService.instance.configureOptimalRefreshRate(),
      // We also add a minimum display time for the splash screen.
      Future.delayed(const Duration(seconds: 2)),
    ];

    // Wait for all initialization tasks to complete.
    await Future.wait(initializationFutures);

    // After initialization, check login status and navigate.
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final String? selectedAccountName = prefs.getString('selectedAccountName');

    if (mounted) {
      if (isLoggedIn && selectedAccountName != null) {
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      } else if (isLoggedIn && selectedAccountName == null) {
        Navigator.of(context).pushReplacementNamed(AppRouter.accountSelection);
      } else {
        Navigator.of(context).pushReplacementNamed(AppRouter.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // Update system UI to match the current theme
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _configureSystemUI();
    });

    // This UI is shown instantly while the app initializes in the background.
    return Scaffold(
      backgroundColor:
          isDarkMode ? const Color(0xFF121212) : theme.scaffoldBackgroundColor,
      body: Center(
        child: Container(
          width: 120,
          height: 120,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/school_logo.png'),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
