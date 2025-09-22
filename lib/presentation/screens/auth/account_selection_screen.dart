// lib/presentation/screens/auth/account_selection_screen.dart

import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_app/core/utils/system_ui_helper.dart';
import 'package:student_app/core/utils/avatar_utils.dart';
import '../../../core/models/account_info.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';

class AccountDataHelper {
  static List<AccountInfo> getAvailableAccounts() {
    return [
      const AccountInfo(
        name: 'Pratibha',
        className: 'X B',
        avatarUrl: 'assets/images/female.png',
      ),
      const AccountInfo(
        name: 'Aman Khanna',
        className: 'X B',
        avatarUrl: 'assets/images/male.png',
      ),
      const AccountInfo(
        name: 'Aryan Khanna',
        className: 'VI B',
        avatarUrl: 'assets/images/male.png',
      ),
    ];
  }
}

class AccountSelectionScreen extends StatefulWidget {
  const AccountSelectionScreen({super.key});

  @override
  State<AccountSelectionScreen> createState() => _AccountSelectionScreenState();
}

class _AccountSelectionScreenState extends State<AccountSelectionScreen>
    with TickerProviderStateMixin {
  List<AccountInfo> _accounts = [];
  AccountInfo? _selectedAccount;
  bool _isLoading = false;
  late TapGestureRecognizer _termsRecognizer;
  late TapGestureRecognizer _privacyRecognizer;
  late AnimationController _loadingController;

  @override
  void initState() {
    super.initState();
    _loadAccounts();
    _initializeGestureRecognizers();

    // Initialize loading animation controller
    _loadingController = AnimationController(
      duration: const Duration(milliseconds: 1000), // 1 second per rotation
      vsync: this,
    );
  }

  void _initializeGestureRecognizers() {
    _termsRecognizer = TapGestureRecognizer()..onTap = _handleTermsOfServiceTap;
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = _handlePrivacyPolicyTap;
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  void _handleTermsOfServiceTap() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Terms of Service tapped - placeholder functionality'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handlePrivacyPolicyTap() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Privacy Policy tapped - placeholder functionality'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _loadAccounts() {
    _accounts = AccountDataHelper.getAvailableAccounts();
  }

  void _handleAccountSelection(AccountInfo account) {
    // Optimize state update to prevent unnecessary rebuilds
    if (_selectedAccount?.name != account.name) {
      setState(() {
        _selectedAccount = account;
        _accounts = _accounts.map((acc) {
          return acc.copyWith(isSelected: acc.name == account.name);
        }).toList();
      });
    }
  }

  bool get _isButtonEnabled => _selectedAccount != null && !_isLoading;

  Future<void> _handleAcceptAndContinue() async {
    if (!_isButtonEnabled || _selectedAccount == null) return;

    // Set loading state immediately
    setState(() => _isLoading = true);

    // Start the loading animation
    _loadingController.repeat();

    try {
      // Start data persistence in background without blocking UI
      unawaited(_persistAccountData());

      // Allow loader to complete rotations (1.6 seconds)
      // This ensures the loader appears smooth and complete
      await Future.delayed(const Duration(milliseconds: 1600));

      // Stop the animation before navigation
      _loadingController.stop();

      // Brief pause to show completion, then navigate
      await Future.delayed(const Duration(milliseconds: 200));

      // Navigate to success screen
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRouter.success);
      }
    } catch (e) {
      // Handle any errors gracefully
      if (mounted) {
        _loadingController.stop();
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Persist account data in background without blocking UI
  Future<void> _persistAccountData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Batch all operations for better performance
      await Future.wait([
        prefs.setString('selectedAccountName', _selectedAccount!.name),
        prefs.setString('selectedAccountClass', _selectedAccount!.className),
        prefs.setString(
            'selectedAccountAvatarUrl', _selectedAccount!.avatarUrl),
        prefs.setBool('isLoggedIn', true),
        prefs.setBool('showConfetti', true),
      ]);
    } catch (e) {
      // Log error but don't block UI
      debugPrint('Error persisting account data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    SystemUIHelper.updateSystemUI(
      navigationBarColor:
          isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA),
    );

    // Define theme-aware colors
    final backgroundColor =
        isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA);
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;
    final buttonDisabledColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.black87.withValues(alpha: 0.12);
    final buttonDisabledTextColor = isDark
        ? Colors.white.withValues(alpha: 0.38)
        : Colors.black87.withValues(alpha: 0.38);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.05),

              // Fast title animation - similar to login page timing
              Text(
                'Choose the account',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              )
                  .animate()
                  .slideY(
                    delay: 100.ms, // Reduced from 200ms
                    begin: -0.3, // Reduced distance
                    duration: 400.ms, // Reduced from 600ms
                    curve: Curves.easeOutCubic,
                  )
                  .fade(delay: 100.ms, duration: 300.ms), // Faster fade

              const SizedBox(height: 6),

              // Fast subtitle animation
              Text(
                'confirm your id',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: subtitleColor,
                ),
              )
                  .animate()
                  .slideY(
                    delay: 200.ms, // Reduced from 400ms
                    begin: -0.2, // Reduced distance
                    duration: 400.ms, // Reduced from 600ms
                    curve: Curves.easeOutCubic,
                  )
                  .fade(delay: 200.ms, duration: 300.ms),

              SizedBox(height: MediaQuery.of(context).size.height * 0.04),

              // Fast account cards animation
              Expanded(
                child: ListView.separated(
                  itemCount: _accounts.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final account = _accounts[index];
                    final isSelected = _selectedAccount?.name == account.name;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (isDark
                                ? AppTheme.primaryColor.withValues(alpha: 0.15)
                                : AppTheme.primaryColor.withValues(alpha: 0.08))
                            : (isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.black.withValues(alpha: 0.03)),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : (isDark
                                  ? Colors.white.withValues(alpha: 0.1)
                                  : Colors.black.withValues(alpha: 0.1)),
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _handleAccountSelection(account),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                // Avatar using AvatarUtils
                                AvatarUtils.buildGenderAvatarWithImageAsset(
                                  studentName: account.name,
                                  radius: 24,
                                  backgroundColor: isSelected
                                      ? AppTheme.primaryColor
                                      : (isDark
                                          ? Colors.white.withValues(alpha: 0.15)
                                          : Colors.black
                                              .withValues(alpha: 0.1)),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        account.name,
                                        style:
                                            theme.textTheme.bodyLarge?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? (isDark
                                                  ? Colors.white
                                                  : Colors.black87)
                                              : textColor,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryColor,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          'Class ${account.className}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: isSelected
                                      ? AppTheme.primaryColor
                                      : (isDark
                                          ? Colors.white38
                                          : Colors.black38),
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .slideY(
                          delay: (300 + (index * 50))
                              .ms, // Much faster stagger (50ms vs 100ms)
                          begin: 0.2, // Reduced distance
                          duration: 400.ms, // Reduced from 600ms
                          curve: Curves.easeOutCubic,
                        )
                        .fade(
                          delay: (300 + (index * 50)).ms,
                          duration: 300.ms, // Faster fade
                        );
                  },
                ),
              ),

              // Fast legal text animation
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: subtitleColor,
                      height: 1.3,
                      fontSize: 12,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'By continuing, you agree to the #school_app_project ',
                      ),
                      TextSpan(
                        text: 'Terms of Service',
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: _termsRecognizer,
                      ),
                      const TextSpan(text: ' & '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: _privacyRecognizer,
                      ),
                    ],
                  ),
                )
                    .animate()
                    .slideY(
                      delay: 450.ms, // Reduced from 1000ms
                      begin: 0.2, // Reduced distance
                      duration: 400.ms, // Reduced from 600ms
                      curve: Curves.easeOutCubic,
                    )
                    .fade(delay: 450.ms, duration: 300.ms),
              ),
              const SizedBox(height: 16),

              // Optimized button with smooth transitions
              SizedBox(
                width: double.infinity,
                height: 48,
                child: AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 150), // Faster animation
                  curve: Curves.easeInOut, // Smoother curve
                  decoration: BoxDecoration(
                    color: _isButtonEnabled
                        ? AppTheme.primaryColor
                        : buttonDisabledColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: _isButtonEnabled
                        ? [
                            BoxShadow(
                              color:
                                  AppTheme.primaryColor.withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _isButtonEnabled ? _handleAcceptAndContinue : null,
                      borderRadius: BorderRadius.circular(16),
                      splashColor: Colors.white.withValues(alpha: 0.1),
                      highlightColor: Colors.white.withValues(alpha: 0.05),
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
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
                              ? SizedBox(
                                  key: const ValueKey('loading'),
                                  width: 24,
                                  height: 24,
                                  child: AnimatedBuilder(
                                    animation: _loadingController,
                                    builder: (context, child) {
                                      return Transform.rotate(
                                        angle: _loadingController.value *
                                            2 *
                                            3.14159,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.white,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                          backgroundColor: Colors.white24,
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : Text(
                                  key: const ValueKey('text'),
                                  'Accept & Continue',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: _isButtonEnabled
                                        ? Colors.white
                                        : buttonDisabledTextColor,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
                  .animate()
                  .slideY(
                    delay: 500.ms, // Reduced from 1200ms
                    begin: 0.2, // Reduced distance
                    duration: 400.ms, // Reduced from 600ms
                    curve: Curves.easeOutCubic,
                  )
                  .fade(delay: 500.ms, duration: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
