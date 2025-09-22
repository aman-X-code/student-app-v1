import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile_models.dart';

/// Privacy settings state with loading and error handling
class PrivacySettingsState {
  final PrivacySettings settings;
  final bool isLoading;
  final String? error;

  const PrivacySettingsState({
    required this.settings,
    this.isLoading = false,
    this.error,
  });

  PrivacySettingsState copyWith({
    PrivacySettings? settings,
    bool? isLoading,
    String? error,
  }) {
    return PrivacySettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Privacy settings provider for managing security and privacy controls
class PrivacySettingsNotifier extends StateNotifier<PrivacySettingsState> {
  PrivacySettingsNotifier()
      : super(const PrivacySettingsState(
          settings: PrivacySettings(),
        )) {
    _loadSettings();
  }

  static const String _settingsKey = 'privacy_settings';

  /// Load privacy settings from SharedPreferences
  Future<void> _loadSettings() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = prefs.getString(_settingsKey);

      PrivacySettings settings = const PrivacySettings();
      if (settingsJson != null) {
        final settingsMap = jsonDecode(settingsJson) as Map<String, dynamic>;
        settings = PrivacySettings.fromJson(settingsMap);
      }

      state = PrivacySettingsState(
        settings: settings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load privacy settings: ${e.toString()}',
      );
    }
  }

  /// Update privacy settings and persist to storage
  Future<void> updateSettings(PrivacySettings settings) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = jsonEncode(settings.toJson());
      await prefs.setString(_settingsKey, settingsJson);

      state = PrivacySettingsState(
        settings: settings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to save privacy settings: ${e.toString()}',
      );
    }
  }

  /// Toggle analytics enabled
  Future<void> toggleAnalytics(bool enabled) async {
    final updatedSettings = state.settings.copyWith(analyticsEnabled: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle crash reporting
  Future<void> toggleCrashReporting(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(crashReportingEnabled: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle data sharing
  Future<void> toggleDataSharing(bool enabled) async {
    final updatedSettings = state.settings.copyWith(dataSharing: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle location tracking
  Future<void> toggleLocationTracking(bool enabled) async {
    final updatedSettings = state.settings.copyWith(locationTracking: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle personalized ads
  Future<void> togglePersonalizedAds(bool enabled) async {
    final updatedSettings = state.settings.copyWith(personalizedAds: enabled);
    await updateSettings(updatedSettings);
  }

  /// Update session timeout
  Future<void> updateSessionTimeout(int minutes) async {
    final updatedSettings =
        state.settings.copyWith(sessionTimeoutMinutes: minutes);
    await updateSettings(updatedSettings);
  }

  /// Toggle biometric authentication
  Future<void> toggleBiometricAuth(bool enabled) async {
    final updatedSettings = state.settings.copyWith(biometricAuth: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle auto logout
  Future<void> toggleAutoLogout(bool enabled) async {
    final updatedSettings = state.settings.copyWith(autoLogout: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle clear cache on logout
  Future<void> toggleClearCacheOnLogout(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(clearCacheOnLogout: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle third party integration
  Future<void> toggleThirdPartyIntegration(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(thirdPartyIntegration: enabled);
    await updateSettings(updatedSettings);
  }

  /// Enable all data privacy features (most restrictive)
  Future<void> enableMaximumPrivacy() async {
    final updatedSettings = state.settings.copyWith(
      analyticsEnabled: false,
      crashReportingEnabled: false,
      dataSharing: false,
      locationTracking: false,
      personalizedAds: false,
      thirdPartyIntegration: false,
    );
    await updateSettings(updatedSettings);
  }

  /// Disable all data privacy features (least restrictive)
  Future<void> enableMinimumPrivacy() async {
    final updatedSettings = state.settings.copyWith(
      analyticsEnabled: true,
      crashReportingEnabled: true,
      dataSharing: true,
      locationTracking: true,
      personalizedAds: true,
      thirdPartyIntegration: true,
    );
    await updateSettings(updatedSettings);
  }

  /// Enable all security features
  Future<void> enableMaximumSecurity() async {
    final updatedSettings = state.settings.copyWith(
      biometricAuth: true,
      autoLogout: true,
      clearCacheOnLogout: true,
      sessionTimeoutMinutes: 15, // Shorter timeout for security
    );
    await updateSettings(updatedSettings);
  }

  /// Disable security features for convenience
  Future<void> enableConvenienceMode() async {
    final updatedSettings = state.settings.copyWith(
      biometricAuth: false,
      autoLogout: false,
      clearCacheOnLogout: false,
      sessionTimeoutMinutes: 480, // 8 hours
    );
    await updateSettings(updatedSettings);
  }

  /// Reset to default settings
  Future<void> resetToDefaults() async {
    await updateSettings(const PrivacySettings());
  }

  /// Clear all privacy settings
  Future<void> clearSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_settingsKey);

      state = const PrivacySettingsState(
        settings: PrivacySettings(),
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to clear privacy settings: ${e.toString()}',
      );
    }
  }

  /// Refresh settings from storage
  Future<void> refreshSettings() async {
    await _loadSettings();
  }

  /// Validate current settings
  bool validateSettings() {
    return state.settings.isValidSessionTimeout;
  }
}

/// Privacy settings provider
final privacySettingsProvider =
    StateNotifierProvider<PrivacySettingsNotifier, PrivacySettingsState>(
  (ref) => PrivacySettingsNotifier(),
);
