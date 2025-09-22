import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile_models.dart';

/// Notification settings state with loading and error handling
class NotificationSettingsState {
  final NotificationSettings settings;
  final bool isLoading;
  final String? error;

  const NotificationSettingsState({
    required this.settings,
    this.isLoading = false,
    this.error,
  });

  NotificationSettingsState copyWith({
    NotificationSettings? settings,
    bool? isLoading,
    String? error,
  }) {
    return NotificationSettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Notification settings provider for managing notification preferences
class NotificationSettingsNotifier
    extends StateNotifier<NotificationSettingsState> {
  NotificationSettingsNotifier()
      : super(const NotificationSettingsState(
          settings: NotificationSettings(),
        )) {
    _loadSettings();
  }

  static const String _settingsKey = 'notification_settings';

  /// Load notification settings from SharedPreferences
  Future<void> _loadSettings() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = prefs.getString(_settingsKey);

      NotificationSettings settings = const NotificationSettings();
      if (settingsJson != null) {
        final settingsMap = jsonDecode(settingsJson) as Map<String, dynamic>;
        settings = NotificationSettings.fromJson(settingsMap);
      }

      state = NotificationSettingsState(
        settings: settings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load notification settings: ${e.toString()}',
      );
    }
  }

  /// Update notification settings and persist to storage
  Future<void> updateSettings(NotificationSettings settings) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = jsonEncode(settings.toJson());
      await prefs.setString(_settingsKey, settingsJson);

      state = NotificationSettingsState(
        settings: settings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to save notification settings: ${e.toString()}',
      );
    }
  }

  /// Toggle homework reminders
  Future<void> toggleHomeworkReminders(bool enabled) async {
    final updatedSettings = state.settings.copyWith(homeworkReminders: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle exam notifications
  Future<void> toggleExamNotifications(bool enabled) async {
    final updatedSettings = state.settings.copyWith(examNotifications: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle result alerts
  Future<void> toggleResultAlerts(bool enabled) async {
    final updatedSettings = state.settings.copyWith(resultAlerts: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle fee reminders
  Future<void> toggleFeeReminders(bool enabled) async {
    final updatedSettings = state.settings.copyWith(feeReminders: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle notice updates
  Future<void> toggleNoticeUpdates(bool enabled) async {
    final updatedSettings = state.settings.copyWith(noticeUpdates: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle message notifications
  Future<void> toggleMessageNotifications(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(messageNotifications: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle announcement alerts
  Future<void> toggleAnnouncementAlerts(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(announcementAlerts: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle system updates
  Future<void> toggleSystemUpdates(bool enabled) async {
    final updatedSettings = state.settings.copyWith(systemUpdates: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle maintenance alerts
  Future<void> toggleMaintenanceAlerts(bool enabled) async {
    final updatedSettings = state.settings.copyWith(maintenanceAlerts: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle push notifications
  Future<void> togglePushNotifications(bool enabled) async {
    final updatedSettings = state.settings.copyWith(pushNotifications: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle email notifications
  Future<void> toggleEmailNotifications(bool enabled) async {
    final updatedSettings =
        state.settings.copyWith(emailNotifications: enabled);
    await updateSettings(updatedSettings);
  }

  /// Toggle SMS notifications
  Future<void> toggleSmsNotifications(bool enabled) async {
    final updatedSettings = state.settings.copyWith(smsNotifications: enabled);
    await updateSettings(updatedSettings);
  }

  /// Enable all academic notifications
  Future<void> enableAllAcademicNotifications() async {
    final updatedSettings = state.settings.copyWith(
      homeworkReminders: true,
      examNotifications: true,
      resultAlerts: true,
    );
    await updateSettings(updatedSettings);
  }

  /// Disable all academic notifications
  Future<void> disableAllAcademicNotifications() async {
    final updatedSettings = state.settings.copyWith(
      homeworkReminders: false,
      examNotifications: false,
      resultAlerts: false,
    );
    await updateSettings(updatedSettings);
  }

  /// Enable all administrative notifications
  Future<void> enableAllAdministrativeNotifications() async {
    final updatedSettings = state.settings.copyWith(
      feeReminders: true,
      noticeUpdates: true,
    );
    await updateSettings(updatedSettings);
  }

  /// Disable all administrative notifications
  Future<void> disableAllAdministrativeNotifications() async {
    final updatedSettings = state.settings.copyWith(
      feeReminders: false,
      noticeUpdates: false,
    );
    await updateSettings(updatedSettings);
  }

  /// Reset to default settings
  Future<void> resetToDefaults() async {
    await updateSettings(const NotificationSettings());
  }

  /// Clear all notification settings
  Future<void> clearSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_settingsKey);

      state = const NotificationSettingsState(
        settings: NotificationSettings(),
      );
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to clear notification settings: ${e.toString()}',
      );
    }
  }

  /// Refresh settings from storage
  Future<void> refreshSettings() async {
    await _loadSettings();
  }
}

/// Notification settings provider
final notificationSettingsProvider = StateNotifierProvider<
    NotificationSettingsNotifier, NotificationSettingsState>(
  (ref) => NotificationSettingsNotifier(),
);
