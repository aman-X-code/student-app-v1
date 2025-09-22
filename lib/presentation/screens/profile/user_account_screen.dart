import 'package:flutter/material.dart';
import 'package:student_app/presentation/widgets/profile_menu_item.dart'; // Using the existing widget
import 'package:student_app/core/utils/avatar_utils.dart';

class UserAccountScreen extends StatelessWidget {
  final Map<String, String> selectedStudent;

  const UserAccountScreen({super.key, required this.selectedStudent});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Placeholder tap handler
    void handleMenuItemTap(String title) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$title tapped - placeholder functionality'),
          duration: const Duration(seconds: 2),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('My Account'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // --- User Info Header ---
          Column(
            children: [
              AvatarUtils.buildGenderAvatarWithImageAsset(
                studentName: selectedStudent['name']!,
                radius: 50,
                backgroundColor:
                    theme.colorScheme.primary.withValues(alpha: 0.1),
              ),
              const SizedBox(height: 16),
              Text(
                selectedStudent['name']!,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Class ${selectedStudent['class']!}',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),

          // --- Menu Items ---
          ProfileMenuItem(
            icon: Icons.person_outline_rounded,
            title: 'Personal Details',
            subtitle: 'View and edit your profile information',
            onTap: () => handleMenuItemTap('Personal Details'),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            icon: Icons.lock_outline_rounded,
            title: 'Change Password',
            subtitle: 'Update your login password',
            onTap: () => handleMenuItemTap('Change Password'),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            icon: Icons.notifications_outlined,
            title: 'Notification Settings',
            subtitle: 'Manage how you receive alerts',
            onTap: () => handleMenuItemTap('Notification Settings'),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            icon: Icons.security_outlined,
            title: 'Privacy & Security',
            subtitle: 'Control your data and privacy settings',
            onTap: () => handleMenuItemTap('Privacy & Security'),
          ),
        ],
      ),
    );
  }
}
