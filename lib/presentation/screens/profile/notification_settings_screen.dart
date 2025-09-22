import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/profile_provider.dart';
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/theme/profile_theme_constants.dart';
import '../../widgets/profile/profile_loading_widgets.dart';
import '../../widgets/profile/profile_error_widgets.dart';

class NotificationSettingsScreen extends ConsumerStatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  ConsumerState<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends ConsumerState<NotificationSettingsScreen> {
  bool _isCheckingPermissions = false;

  // Cache for toggle states to avoid unnecessary rebuilds
  final Map<String, bool> _toggleStatesCache = {};

  @override
  void initState() {
    super.initState();
    _checkNotificationPermissions();
  }

  // Removed animation initialization - no longer needed

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _checkNotificationPermissions() async {
    // Removed permission popup - no longer needed
    setState(() {
      _isCheckingPermissions = false;
    });
  }

  // Removed permission request method - no longer needed

  // Removed permission dialog - no longer needed

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notificationState = ref.watch(notificationSettingsProvider);

    // Update system UI to match theme
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemUIHelper.updateSystemUI(
        navigationBarColor: theme.scaffoldBackgroundColor,
      );
    });

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Notification Settings',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: _buildBody(context, notificationState),
    );
  }

  Widget _buildBody(
      BuildContext context, NotificationSettingsState notificationState) {
    final theme = Theme.of(context);
    final isLoading = notificationState.isLoading;
    final error = notificationState.error;
    final settings = notificationState.settings;

    // Show loading skeleton
    if (isLoading && error == null) {
      return ProfileLoadingWidgets.notificationSettingsListSkeleton(context);
    }

    // Show error state
    if (error != null && !isLoading) {
      return ProfileErrorWidgets.dataLoadingError(
        context: context,
        dataType: 'notification settings',
        specificError: error,
        onRetry: () {
          ref.read(notificationSettingsProvider.notifier).clearError();
          ref.read(notificationSettingsProvider.notifier).reloadSettings();
        },
      );
    }

    // Show main content
    return Column(
      children: [
        // Show inline error if there's an error during operation
        if (error != null && !isLoading)
          Padding(
            padding: ProfileThemeConstants.screenPadding,
            child: ProfileErrorWidgets.inlineErrorBanner(
              context: context,
              error: error,
              onDismiss: () =>
                  ref.read(notificationSettingsProvider.notifier).clearError(),
            ),
          ),

        Expanded(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: ProfileThemeConstants.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_isCheckingPermissions)
                  Container(
                    padding: ProfileThemeConstants.cardPadding,
                    margin: const EdgeInsets.only(
                        bottom: ProfileThemeConstants.spacingXL),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: ProfileThemeConstants.spacingM),
                        Text(
                          'Checking notification permissions...',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                // Notification Channels Section
                _buildSectionHeader(
                  context,
                  'Notification Channels',
                  'Choose how you want to receive notifications',
                ),
                const SizedBox(height: ProfileThemeConstants.spacingL),
                _buildNotificationTile(
                  context,
                  'Push Notifications',
                  'Receive notifications on your device',
                  Icons.notifications_active_outlined,
                  settings.pushNotifications,
                  'pushNotifications',
                ),
                _buildNotificationTile(
                  context,
                  'Email Notifications',
                  'Receive notifications via email',
                  Icons.email_outlined,
                  settings.emailNotifications,
                  'emailNotifications',
                ),
                _buildNotificationTile(
                  context,
                  'SMS Notifications',
                  'Receive notifications via SMS',
                  Icons.sms_outlined,
                  settings.smsNotifications,
                  'smsNotifications',
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXXXL),

                // Academic Notifications Section
                _buildSectionHeader(
                  context,
                  'Academic Notifications',
                  'Stay updated with your academic activities',
                ),
                const SizedBox(height: ProfileThemeConstants.spacingL),
                _buildNotificationTile(
                  context,
                  'Homework Reminders',
                  'Get reminded about pending homework',
                  Icons.assignment_outlined,
                  settings.homeworkReminders,
                  'homeworkReminders',
                ),
                _buildNotificationTile(
                  context,
                  'Exam Notifications',
                  'Receive alerts about upcoming exams',
                  Icons.quiz_outlined,
                  settings.examNotifications,
                  'examNotifications',
                ),
                _buildNotificationTile(
                  context,
                  'Academic Alerts',
                  'Get notified when academic results are published',
                  Icons.grade_outlined,
                  settings.resultAlerts,
                  'resultAlerts',
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXXXL),

                // Administrative Notifications Section
                _buildSectionHeader(
                  context,
                  'Administrative Notifications',
                  'Important updates from school administration',
                ),
                const SizedBox(height: ProfileThemeConstants.spacingL),
                _buildNotificationTile(
                  context,
                  'Fee Reminders',
                  'Get reminded about fee payments',
                  Icons.payment_outlined,
                  settings.feeReminders,
                  'feeReminders',
                ),
                _buildNotificationTile(
                  context,
                  'Notice Updates',
                  'Receive school notices and announcements',
                  Icons.campaign_outlined,
                  settings.noticeUpdates,
                  'noticeUpdates',
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXXXL),

                // Communication Notifications Section
                _buildSectionHeader(
                  context,
                  'Communication Notifications',
                  'Stay connected with messages and updates',
                ),
                const SizedBox(height: ProfileThemeConstants.spacingL),
                _buildNotificationTile(
                  context,
                  'Message Notifications',
                  'Get notified about new messages',
                  Icons.message_outlined,
                  settings.messageNotifications,
                  'messageNotifications',
                ),
                _buildNotificationTile(
                  context,
                  'Announcement Alerts',
                  'Receive important announcements',
                  Icons.announcement_outlined,
                  settings.announcementAlerts,
                  'announcementAlerts',
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXXXL),

                // System Notifications Section
                _buildSectionHeader(
                  context,
                  'System Notifications',
                  'App updates and maintenance alerts',
                ),
                const SizedBox(height: ProfileThemeConstants.spacingL),
                _buildNotificationTile(
                  context,
                  'System Updates',
                  'Get notified about app updates',
                  Icons.system_update_outlined,
                  settings.systemUpdates,
                  'systemUpdates',
                ),
                _buildNotificationTile(
                  context,
                  'Maintenance Alerts',
                  'Receive maintenance and downtime notifications',
                  Icons.build_outlined,
                  settings.maintenanceAlerts,
                  'maintenanceAlerts',
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXXXL),

                // Information Card
                Container(
                  padding: ProfileThemeConstants.cardPadding,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer
                        .withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: theme.colorScheme.primary,
                        size: 24,
                      ),
                      const SizedBox(width: ProfileThemeConstants.spacingM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notification Settings',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(
                                height: ProfileThemeConstants.spacingXS),
                            Text(
                              'Changes are saved automatically. You can modify these settings anytime.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: ProfileThemeConstants.spacingXL),

                // Extra padding to ensure content is above navigation bar
                SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(
      BuildContext context, String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ProfileThemeConstants.sectionHeaderStyle(context),
        ),
        const SizedBox(height: ProfileThemeConstants.spacingXS),
        Text(
          subtitle,
          style: ProfileThemeConstants.sectionSubtitleStyle(context),
        ),
      ],
    );
  }

  Widget _buildNotificationTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    bool value,
    String settingKey,
  ) {
    final theme = Theme.of(context);
    final notificationNotifier =
        ref.read(notificationSettingsProvider.notifier);

    return RepaintBoundary(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: ProfileThemeConstants.spacingM),
        decoration: ProfileThemeConstants.cardDecoration(context),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleToggleChange(
                settingKey, !value, title, notificationNotifier),
            borderRadius:
                BorderRadius.circular(ProfileThemeConstants.borderRadiusL),
            child: Padding(
              padding: ProfileThemeConstants.tilePadding,
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(
                        ProfileThemeConstants.spacingS + 2),
                    decoration: ProfileThemeConstants.interactiveDecoration(
                        context,
                        isActive: value),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        icon,
                        key: ValueKey('$settingKey-$value'),
                        color: value
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: ProfileThemeConstants.spacingL),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: ProfileThemeConstants.tileTitleStyle(context),
                        ),
                        const SizedBox(height: ProfileThemeConstants.spacingXS),
                        Text(
                          subtitle,
                          style:
                              ProfileThemeConstants.tileSubtitleStyle(context),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: ProfileThemeConstants.spacingL),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Switch.adaptive(
                      key: ValueKey('switch-$settingKey-$value'),
                      value: value,
                      onChanged: (newValue) => _handleToggleChange(
                          settingKey, newValue, title, notificationNotifier),
                      activeThumbColor: theme.colorScheme.primary,
                      activeTrackColor:
                          theme.colorScheme.primary.withValues(alpha: 0.3),
                      inactiveThumbColor: theme.colorScheme.outline,
                      inactiveTrackColor:
                          theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Optimized toggle change handler without animations
  Future<void> _handleToggleChange(
    String settingKey,
    bool newValue,
    String title,
    NotificationSettingsNotifier notifier,
  ) async {
    // Cache the new state for immediate UI feedback
    _toggleStatesCache[settingKey] = newValue;

    // Update setting asynchronously without blocking UI
    await notifier.updateSetting(settingKey, newValue);
  }
}
