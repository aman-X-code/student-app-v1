import 'package:flutter/material.dart';
// Removed services import - no longer needed
import 'package:url_launcher/url_launcher.dart';
// Removed package_info_plus import - no longer needed
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/theme/profile_theme_constants.dart';
// Removed loading and error widgets imports - no longer needed

class AboutDigiSchoolScreen extends StatefulWidget {
  const AboutDigiSchoolScreen({super.key});

  @override
  State<AboutDigiSchoolScreen> createState() => _AboutDigiSchoolScreenState();
}

class _AboutDigiSchoolScreenState extends State<AboutDigiSchoolScreen> {
  // Simplified state - no longer need to load package info

  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not launch $url'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error launching URL: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Removed unused _copyToClipboard method

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          'About DigiSchool',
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
      body: RepaintBoundary(
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    // Simplified body - no loading states needed
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: ProfileThemeConstants.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppHeader(),
          const SizedBox(height: ProfileThemeConstants.spacingXL),
          _buildLegalLinks(),
          const SizedBox(height: ProfileThemeConstants.spacingXL),
          _buildDeveloperInfo(),

          // Extra padding to ensure content is above navigation bar
          SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
        ],
      ),
    );
  }

  Widget _buildAppHeader() {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        children: [
          // Clean logo without background
          SizedBox(
            width: 120,
            height: 120,
            child: Image.asset(
              'assets/images/DiGiSchool_logo.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.school,
                  size: 60,
                  color: theme.colorScheme.primary,
                );
              },
            ),
          ),
          const SizedBox(height: ProfileThemeConstants.spacingL),
          Text(
            'DigiSchool',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: ProfileThemeConstants.spacingS),
          Text(
            'Modern Student Management System',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: ProfileThemeConstants.spacingM),
          // Description text with background container and justified alignment
          Container(
            margin: const EdgeInsets.symmetric(
                horizontal: ProfileThemeConstants.spacingM),
            padding: const EdgeInsets.all(ProfileThemeConstants.spacingL),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              borderRadius:
                  BorderRadius.circular(ProfileThemeConstants.borderRadiusL),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Text(
              'The next-gen tech suite for schools and colleges. We aim to provide an ecosystem of innovative tech solutions to schools like their website, mobile apps, and ERP.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                height: 1.5,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }

  // Removed App Information section - not needed

  // Removed Key Features section - not needed

  Widget _buildLegalLinks() {
    return _buildSection(
      title: 'Legal',
      child: Column(
        children: [
          _buildLinkTile(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            subtitle: 'Read our terms and conditions',
            onTap: () => _launchUrl('https://digischool.com/terms'),
          ),
          const SizedBox(height: 12),
          _buildLinkTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Learn how we protect your data',
            onTap: () => _launchUrl('https://digischool.com/privacy'),
          ),
        ],
      ),
    );
  }

  Widget _buildDeveloperInfo() {
    return _buildSection(
      title: 'Developer Information',
      child: Column(
        children: [
          _buildInfoTile(
            icon: Icons.business_outlined,
            title: 'Developed by',
            subtitle: 'DigiSchool Technologies Pvt. Ltd.',
          ),
          const SizedBox(height: 12),
          _buildLinkTile(
            icon: Icons.email_outlined,
            title: 'Contact Us',
            subtitle: 'support@digischool.com',
            onTap: () => _launchUrl('mailto:support@digischool.com'),
          ),
          const SizedBox(height: 12),
          _buildLinkTile(
            icon: Icons.language_outlined,
            title: 'Website',
            subtitle: 'www.digischool.com',
            onTap: () => _launchUrl('https://www.digischool.com'),
          ),
          const SizedBox(height: 12),
          _buildInfoTile(
            icon: Icons.copyright_outlined,
            title: 'Copyright',
            subtitle: '© 2024 DigiSchool Technologies. All rights reserved.',
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ProfileThemeConstants.sectionHeaderStyle(context),
        ),
        const SizedBox(height: ProfileThemeConstants.spacingL),
        child,
      ],
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);

    return Container(
      decoration: ProfileThemeConstants.cardDecoration(context),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius:
              BorderRadius.circular(ProfileThemeConstants.borderRadiusM),
          child: Padding(
            padding: ProfileThemeConstants.tilePadding,
            child: Row(
              children: [
                Icon(
                  icon,
                  color: theme.colorScheme.primary,
                  size: ProfileThemeConstants.iconSizeM,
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
                        style: ProfileThemeConstants.tileSubtitleStyle(context),
                      ),
                    ],
                  ),
                ),
                if (onTap != null)
                  Icon(
                    Icons.content_copy,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    size: ProfileThemeConstants.iconSizeS,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Removed unused _buildFeatureTile method

  Widget _buildLinkTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return Container(
      decoration: ProfileThemeConstants.cardDecoration(context),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius:
              BorderRadius.circular(ProfileThemeConstants.borderRadiusM),
          child: Padding(
            padding: ProfileThemeConstants.tilePadding,
            child: Row(
              children: [
                Icon(
                  icon,
                  color: theme.colorScheme.primary,
                  size: ProfileThemeConstants.iconSizeM,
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
                        style: ProfileThemeConstants.tileSubtitleStyle(context),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.open_in_new,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  size: ProfileThemeConstants.iconSizeS,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
