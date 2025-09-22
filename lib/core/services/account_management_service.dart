import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/account_info.dart';
import '../models/profile_models.dart';
import '../providers/profile_provider.dart';

/// Service for managing account switching and data persistence
class AccountManagementService {
  static const String _currentAccountKey = 'selectedAccountName';
  static const String _lastLogoutTimeKey = 'lastLogoutTime';
  static const String _appRestartCountKey = 'appRestartCount';

  /// Switch to a different account and load all associated data
  static Future<bool> switchAccount(String accountName, Ref ref) async {
    try {
      // Validate account exists
      final availableAccounts = AccountDataHelper.getAvailableAccounts();
      final accountExists =
          availableAccounts.any((account) => account.name == accountName);

      if (!accountExists) {
        throw Exception('Account "$accountName" not found');
      }

      // Update current account in SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currentAccountKey, accountName);

      // Update account info in SharedPreferences (for compatibility with existing code)
      final accountInfo = AccountDataHelper.getAccountByName(accountName);
      if (accountInfo != null) {
        await prefs.setString('selectedAccountName', accountInfo.name);
        await prefs.setString('selectedAccountClass', accountInfo.className);
        await prefs.setString(
            'selectedAccountAvatarUrl', accountInfo.avatarUrl);
      }

      // Trigger reload of all profile providers
      await _reloadAllProviders(ref);

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Reload all profile-related providers after account switch
  static Future<void> _reloadAllProviders(Ref ref) async {
    try {
      // Reload profile data
      await ref.read(profileProvider.notifier).reloadProfile();

      // Reload notification settings
      await ref.read(notificationSettingsProvider.notifier).reloadSettings();

      // Reload privacy settings
      await ref.read(privacySettingsProvider.notifier).reloadSettings();
    } catch (e) {
      // Handle errors gracefully - individual providers will handle their own errors
    }
  }

  /// Get current account name
  static Future<String?> getCurrentAccountName() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_currentAccountKey);
    } catch (e) {
      return null;
    }
  }

  /// Handle logout with optional data clearing based on privacy settings
  static Future<bool> handleLogout(Ref ref, {bool forceLogout = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get current privacy settings to determine data clearing behavior
      final privacySettings = ref.read(privacySettingsDataProvider);

      // Record logout time
      await prefs.setInt(
          _lastLogoutTimeKey, DateTime.now().millisecondsSinceEpoch);

      // Clear data based on privacy settings
      if (privacySettings.clearCacheOnLogout || forceLogout) {
        await _clearAccountData(ref, clearAllAccounts: false);
      }

      // Clear authentication data
      await prefs.remove('auth_token');
      await prefs.remove('user_data');
      await prefs.setBool('isLoggedIn', false);

      // Clear current account selection if force logout
      if (forceLogout) {
        await prefs.remove(_currentAccountKey);
        await prefs.remove('selectedAccountName');
        await prefs.remove('selectedAccountClass');
        await prefs.remove('selectedAccountAvatarUrl');
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Clear account data based on privacy settings
  static Future<bool> _clearAccountData(Ref ref,
      {bool clearAllAccounts = false}) async {
    try {
      // Clear profile data
      await ref
          .read(profileProvider.notifier)
          .clearProfileData(clearAllAccounts: clearAllAccounts);

      // Clear notification settings
      await ref
          .read(notificationSettingsProvider.notifier)
          .clearNotificationSettings(clearAllAccounts: clearAllAccounts);

      // Clear privacy settings (but keep the clearCacheOnLogout preference)
      if (clearAllAccounts) {
        await ref
            .read(privacySettingsProvider.notifier)
            .clearPrivacySettings(clearAllAccounts: clearAllAccounts);
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Handle app restart and restore data
  static Future<bool> handleAppRestart(Ref ref) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Increment restart count for analytics
      final restartCount = prefs.getInt(_appRestartCountKey) ?? 0;
      await prefs.setInt(_appRestartCountKey, restartCount + 1);

      // Check if user is logged in
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      if (!isLoggedIn) {
        return false;
      }

      // Get current account
      final currentAccount = await getCurrentAccountName();
      if (currentAccount == null) {
        return false;
      }

      // Validate account still exists
      final availableAccounts = AccountDataHelper.getAvailableAccounts();
      final accountExists =
          availableAccounts.any((account) => account.name == currentAccount);

      if (!accountExists) {
        // Account no longer exists, clear selection
        await prefs.remove(_currentAccountKey);
        await prefs.remove('selectedAccountName');
        return false;
      }

      // Check session timeout
      final privacySettings = ref.read(privacySettingsDataProvider);
      if (privacySettings.autoLogout &&
          await _isSessionExpired(privacySettings.sessionTimeoutMinutes)) {
        await handleLogout(ref);
        return false;
      }

      // Restore all data for current account
      await _reloadAllProviders(ref);

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if session has expired based on last activity
  static Future<bool> _isSessionExpired(int timeoutMinutes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastLogoutTime = prefs.getInt(_lastLogoutTimeKey);

      if (lastLogoutTime == null) {
        return false; // No previous logout recorded
      }

      final now = DateTime.now().millisecondsSinceEpoch;
      final timeDifference = now - lastLogoutTime;
      final timeoutMilliseconds = timeoutMinutes * 60 * 1000;

      return timeDifference > timeoutMilliseconds;
    } catch (e) {
      return false;
    }
  }

  /// Get all account profiles for account switching UI
  static Future<Map<String, StudentPersonalInfo>> getAllAccountProfiles(
      Ref ref) async {
    try {
      return await ref.read(profileProvider.notifier).getAllAccountProfiles();
    } catch (e) {
      return {};
    }
  }

  /// Validate data integrity across all accounts
  static Future<Map<String, bool>> validateAccountDataIntegrity() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final availableAccounts = AccountDataHelper.getAvailableAccounts();
      final integrity = <String, bool>{};

      for (final account in availableAccounts) {
        bool isValid = true;

        // Check profile data
        final profileKey = 'student_profile_data_${account.name}';
        final profileJson = prefs.getString(profileKey);
        if (profileJson != null) {
          try {
            StudentPersonalInfo.fromJsonString(profileJson);
          } catch (e) {
            isValid = false;
          }
        }

        // Check notification settings
        final notificationKey = 'notification_settings_${account.name}';
        final notificationJson = prefs.getString(notificationKey);
        if (notificationJson != null) {
          try {
            NotificationSettings.fromJsonString(notificationJson);
          } catch (e) {
            isValid = false;
          }
        }

        // Check privacy settings
        final privacyKey = 'privacy_settings_${account.name}';
        final privacyJson = prefs.getString(privacyKey);
        if (privacyJson != null) {
          try {
            PrivacySettings.fromJsonString(privacyJson);
          } catch (e) {
            isValid = false;
          }
        }

        integrity[account.name] = isValid;
      }

      return integrity;
    } catch (e) {
      return {};
    }
  }

  /// Repair corrupted account data
  static Future<bool> repairAccountData(String accountName, Ref ref) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Remove corrupted data
      await prefs.remove('student_profile_data_$accountName');
      await prefs.remove('notification_settings_$accountName');
      await prefs.remove('privacy_settings_$accountName');

      // If this is the current account, reload providers to regenerate default data
      final currentAccount = await getCurrentAccountName();
      if (currentAccount == accountName) {
        await _reloadAllProviders(ref);
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Export account data for backup
  static Future<Map<String, dynamic>?> exportAccountData(
      String accountName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final exportData = <String, dynamic>{};

      // Export profile data
      final profileKey = 'student_profile_data_$accountName';
      final profileJson = prefs.getString(profileKey);
      if (profileJson != null) {
        exportData['profile'] = profileJson;
      }

      // Export notification settings
      final notificationKey = 'notification_settings_$accountName';
      final notificationJson = prefs.getString(notificationKey);
      if (notificationJson != null) {
        exportData['notifications'] = notificationJson;
      }

      // Export privacy settings
      final privacyKey = 'privacy_settings_$accountName';
      final privacyJson = prefs.getString(privacyKey);
      if (privacyJson != null) {
        exportData['privacy'] = privacyJson;
      }

      // Only add metadata if we have actual data to export
      if (exportData.isNotEmpty) {
        exportData['accountName'] = accountName;
        exportData['exportTime'] = DateTime.now().toIso8601String();
        return exportData;
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  /// Import account data from backup
  static Future<bool> importAccountData(
      String accountName, Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Validate data structure
      if (data['accountName'] != accountName) {
        return false;
      }

      // Import profile data
      if (data['profile'] != null) {
        final profileKey = 'student_profile_data_$accountName';
        await prefs.setString(profileKey, data['profile']);
      }

      // Import notification settings
      if (data['notifications'] != null) {
        final notificationKey = 'notification_settings_$accountName';
        await prefs.setString(notificationKey, data['notifications']);
      }

      // Import privacy settings
      if (data['privacy'] != null) {
        final privacyKey = 'privacy_settings_$accountName';
        await prefs.setString(privacyKey, data['privacy']);
      }

      return true;
    } catch (e) {
      return false;
    }
  }
}

/// Provider for account management service
final accountManagementServiceProvider =
    Provider<AccountManagementService>((ref) {
  return AccountManagementService();
});
