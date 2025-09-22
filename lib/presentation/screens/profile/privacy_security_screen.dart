import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/profile_provider.dart';
// Removed unused import
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/theme/profile_theme_constants.dart';
import '../../widgets/profile/profile_loading_widgets.dart';
import '../../widgets/profile/profile_error_widgets.dart';

class PrivacySecurityScreen extends ConsumerWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final privacyState = ref.watch(privacySettingsProvider);
    final privacyNotifier = ref.read(privacySettingsProvider.notifier);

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
          'Privacy & Security',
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
      body: _buildBody(context, privacyState, privacyNotifier),
    );
  }

  Widget _buildBody(BuildContext context, PrivacySettingsState privacyState,
      PrivacySettingsNotifier privacyNotifier) {
    final isLoading = privacyState.isLoading;
    final error = privacyState.error;

    // Show loading skeleton
    if (isLoading && error == null) {
      return ProfileLoadingWidgets.privacySettingsListSkeleton(context);
    }

    // Show error state
    if (error != null && !isLoading) {
      return ProfileErrorWidgets.dataLoadingError(
        context: context,
        dataType: 'privacy settings',
        specificError: error,
        onRetry: () {
          privacyNotifier.clearError();
          privacyNotifier.reloadSettings();
        },
      );
    }

    // Show main content
    return Column(
      children: [
        // Show inline error if there's an error during operation
        if (error != null && !isLoading)
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ProfileErrorWidgets.inlineErrorBanner(
              context: context,
              error: error,
              onDismiss: () => privacyNotifier.clearError(),
            ),
          ),

        Expanded(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: ProfileThemeConstants.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Basic Settings Section
                _buildSectionHeader(
                  context,
                  'Basic Settings',
                  'Essential app settings and preferences',
                ),
                const SizedBox(height: 16),
                _buildPrivacyCard(
                  context,
                  children: [
                    _buildToggleTile(
                      context,
                      title: 'Analytics',
                      subtitle: 'Help improve the app by sharing usage data',
                      value: privacyState.settings.analyticsEnabled,
                      onChanged: (value) => privacyNotifier.updateSetting(
                        'analyticsEnabled',
                        value,
                      ),
                    ),
                    _buildDivider(context),
                    _buildToggleTile(
                      context,
                      title: 'Crash Reporting',
                      subtitle:
                          'Automatically send crash reports to help fix issues',
                      value: privacyState.settings.crashReportingEnabled,
                      onChanged: (value) => privacyNotifier.updateSetting(
                        'crashReportingEnabled',
                        value,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),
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

  Widget _buildPrivacyCard(BuildContext context,
      {required List<Widget> children}) {
    return Container(
      decoration: ProfileThemeConstants.cardDecoration(context),
      child: Column(children: children),
    );
  }

  Widget _buildToggleTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final theme = Theme.of(context);

    return RepaintBoundary(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onChanged(!value),
            borderRadius:
                BorderRadius.circular(ProfileThemeConstants.borderRadiusL),
            child: Padding(
              padding: ProfileThemeConstants.tilePadding,
              child: Row(
                children: [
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
                      key: ValueKey('$title-$value'),
                      value: value,
                      onChanged: onChanged,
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

  // Removed unused methods that were referencing deleted functionality

  Widget _buildDivider(BuildContext context) {
    final theme = Theme.of(context);
    return Divider(
      height: 1,
      thickness: 1,
      color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
      indent: 16,
      endIndent: 16,
    );
  }

  // Removed session timeout dialog method

  // Removed unused dialog methods
}
