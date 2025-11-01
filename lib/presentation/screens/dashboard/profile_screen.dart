import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_app/core/providers/theme_provider.dart';
import 'package:student_app/core/router/app_router.dart';
import 'package:student_app/presentation/widgets/appearance_bottom_sheet.dart';
import 'package:student_app/presentation/widgets/manage_accounts_sheet.dart';
import 'package:student_app/presentation/widgets/profile_menu_item.dart';
import 'package:student_app/presentation/widgets/student_id_card.dart';

class ProfileScreen extends ConsumerWidget {
  final Map<String, String> selectedStudent;
  final List<Map<String, String>> students;
  final Future<void> Function(Map<String, String>) onSwitchAccount;

  const ProfileScreen({
    super.key,
    required this.selectedStudent,
    required this.students,
    required this.onSwitchAccount,
  });

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }

  // --- FIX: New method to show the bottom sheet ---
  void _showAppearanceSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AppearanceBottomSheet(),
    );
  }

  void _handleMenuItemTap(BuildContext context, String title) {
    switch (title) {
      case 'Account Details':
        Navigator.of(context).pushNamed(AppRouter.personalDetails);
        break;
      case 'Notification Settings':
        Navigator.of(context).pushNamed(AppRouter.notificationSettings);
        break;
      case 'Privacy & Security':
        Navigator.of(context).pushNamed(AppRouter.privacySecurity);
        break;
      case 'About DigiSchool':
        Navigator.of(context).pushNamed(AppRouter.aboutDigiSchool);
        break;
      default:
      // This can be removed or left for other items
    }
  }

  Future<void> _showManageAccountsSheet(BuildContext context) async {
    final selectedStudentFromSheet =
        await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ManageAccountsSheet(
          students: students,
          selectedStudent: selectedStudent,
        );
      },
    );

    if (selectedStudentFromSheet != null && context.mounted) {
      await onSwitchAccount(selectedStudentFromSheet);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                // Student ID Card with Lanyard
                StudentIdCard(
                  selectedStudent: selectedStudent,
                ),
                Transform.translate(
                  offset: const Offset(0, -20), // Move tabs up to match ID card
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      ProfileMenuItem(
                        icon: Icons.switch_account_outlined,
                        title: 'Switch Account',
                        subtitle: 'Change to a different student profile',
                        onTap: () => _showManageAccountsSheet(context),
                      ),
                      const SizedBox(height: 12),
                      ProfileMenuItem(
                        icon: Icons.person_outline_rounded,
                        title: 'Account Details',
                        subtitle: 'View and edit your profile information',
                        onTap: () =>
                            _handleMenuItemTap(context, 'Account Details'),
                      ),
                      const SizedBox(height: 12),
                      // --- FIX: Updated Appearance menu item ---
                      ProfileMenuItem(
                        icon: Icons.brightness_6_outlined,
                        title: 'Appearance',
                        subtitle: _themeModeToString(themeMode),
                        onTap: () => _showAppearanceSheet(context),
                      ),
                      // --- END OF FIX ---
                      const SizedBox(height: 12),
                      ProfileMenuItem(
                        icon: Icons.notifications_outlined,
                        title: 'Notification Settings',
                        subtitle: 'Manage how you receive alerts',
                        onTap: () => _handleMenuItemTap(
                            context, 'Notification Settings'),
                      ),
                      const SizedBox(height: 12),
                      ProfileMenuItem(
                        icon: Icons.security_outlined,
                        title: 'Privacy & Security',
                        subtitle: 'Control your data and privacy settings',
                        onTap: () =>
                            _handleMenuItemTap(context, 'Privacy & Security'),
                      ),
                      const SizedBox(height: 12),
                      ProfileMenuItem(
                        icon: Icons.info_outline_rounded,
                        title: 'About DigiSchool',
                        subtitle: 'Learn more about the app and its features',
                        onTap: () =>
                            _handleMenuItemTap(context, 'About DigiSchool'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Custom painter for ID card pattern
class IDCardPatternPainter extends CustomPainter {
  final Color color;

  IDCardPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Create subtle dot pattern
    const dotRadius = 2.0;
    const spacing = 12.0;

    for (double x = spacing; x < size.width; x += spacing) {
      for (double y = spacing; y < size.height; y += spacing) {
        canvas.drawCircle(
          Offset(x, y),
          dotRadius,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
