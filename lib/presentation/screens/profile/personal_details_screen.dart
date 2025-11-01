import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/providers/profile_provider.dart';
import '../../../core/models/profile_models.dart';
import '../../../core/utils/profile_performance_monitor.dart';
import '../../../core/router/app_router.dart';

class PersonalDetailsScreen extends ConsumerStatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  ConsumerState<PersonalDetailsScreen> createState() =>
      _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends ConsumerState<PersonalDetailsScreen> {
  @override
  void initState() {
    super.initState();
    ProfilePerformanceMonitor.startTimer('PersonalDetailsScreen_Init');
    ProfilePerformanceMonitor.stopTimer('PersonalDetailsScreen_Init');
    ProfilePerformanceMonitor.measureFramePerformance('PersonalDetailsScreen');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Account Details'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : Colors.black,
        ),
        titleTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final personalInfo = ref.watch(personalInfoProvider);

          return _buildPersonalDetailsContent(personalInfo, theme, isDark);
        },
      ),
    );
  }

  Widget _buildPersonalDetailsContent(
      StudentPersonalInfo personalInfo, ThemeData theme, bool isDark) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              title: 'Student Information',
              icon: Icons.person_outline,
              theme: theme,
              isDark: isDark,
              children: [
                _buildInfoRow(
                    'Full Name', personalInfo.name, Icons.person_outline,
                    isDark: isDark),
                _buildInfoRow(
                    'Class', personalInfo.className, Icons.school_outlined,
                    isDark: isDark),
                _buildInfoRow('Roll Number', personalInfo.rollNumber,
                    Icons.numbers_outlined,
                    isDark: isDark),
                _buildInfoRow(
                    'Email Address', personalInfo.email, Icons.email_outlined,
                    isDark: isDark),
                _buildInfoRow(
                    'Phone Number', personalInfo.phone, Icons.phone_outlined,
                    isDark: isDark),
                _buildInfoRow('Date of Birth', personalInfo.dateOfBirth,
                    Icons.calendar_today_outlined,
                    isDark: isDark),
                _buildInfoRow('Blood Group', personalInfo.bloodGroup,
                    Icons.bloodtype_outlined,
                    isDark: isDark),
                _buildInfoRow('Admission Date', personalInfo.admissionDate,
                    Icons.event_outlined,
                    isDark: isDark),
                _buildInfoRow(
                    'Address', personalInfo.address, Icons.location_on_outlined,
                    isDark: isDark, isMultiLine: true),
              ],
            ),
            const SizedBox(height: 24),
            _buildInfoCard(
              title: 'Parent/Guardian Information',
              icon: Icons.family_restroom_outlined,
              theme: theme,
              isDark: isDark,
              children: [
                _buildInfoRow('Parent Name', personalInfo.parentName,
                    Icons.person_outline,
                    isDark: isDark),
                _buildInfoRow('Parent Phone', personalInfo.parentPhone,
                    Icons.phone_outlined,
                    isDark: isDark),
                _buildInfoRow('Parent Email', personalInfo.parentEmail,
                    Icons.email_outlined,
                    isDark: isDark),
                _buildInfoRow('Emergency Contact',
                    personalInfo.emergencyContact, Icons.emergency_outlined,
                    isDark: isDark),
              ],
            ),
            const SizedBox(height: 24),
            _buildNoteCard(theme, isDark),
            const SizedBox(height: 24),
            _buildLogoutButton(theme, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(ThemeData theme, bool isDark) {
    return Material(
      color: theme.colorScheme.error.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _showLogoutConfirmation(context, theme),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(Icons.logout, color: theme.colorScheme.error),
              const SizedBox(width: 16),
              Text(
                'Logout',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.error.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showLogoutConfirmation(
      BuildContext context, ThemeData theme) async {
    final shouldLogout = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.logout,
                      color: theme.colorScheme.error,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Logout',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Are you sure you want to logout?',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.error,
                          foregroundColor: theme.colorScheme.onError,
                        ),
                        child: const Text('Logout'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (shouldLogout == true && context.mounted) {
      await _logout(context);
    }
  }

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    // Clear all authentication and account data
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('selectedAccountName');
    await prefs.remove('selectedAccountClass');
    await prefs.remove('selectedAccountAvatarUrl');
    await prefs.remove('auth_token');
    await prefs.remove('user_data');

    if (context.mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.login,
        (Route<dynamic> route) => false,
      );
    }
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required ThemeData theme,
    required bool isDark,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? theme.colorScheme.surface.withValues(alpha: 0.4)
            : Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: 0.2),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18, // Increased font size
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon,
      {bool isDark = false, bool isMultiLine = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment:
            isMultiLine ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.grey.withValues(alpha: 0.2)
                  : Colors.grey.withValues(alpha: 0.1), // Improved contrast
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 16,
              color: isDark
                  ? Colors.grey.shade300
                  : Colors.grey.shade600, // Better contrast
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13, // Increased font size
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? Colors.grey.shade300
                        : Colors.grey.shade600, // Better contrast
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isNotEmpty ? value : 'Not provided',
                  style: TextStyle(
                    fontSize: 16, // Increased font size for better readability
                    fontWeight: FontWeight.w500,
                    color: value.isNotEmpty
                        ? (isDark
                            ? Colors.white
                            : Colors.black) // Better contrast
                        : (isDark
                            ? Colors.grey.shade500
                            : Colors.grey
                                .shade400), // Better contrast for empty values
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard(ThemeData theme, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              color: theme.colorScheme.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Personal details are managed by the school and cannot be edited by students. Please contact the school administration for any updates.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
