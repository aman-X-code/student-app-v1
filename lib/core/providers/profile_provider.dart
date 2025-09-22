import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile_models.dart';
import '../models/account_info.dart';

/// State for profile management
class ProfileState {
  final StudentPersonalInfo personalInfo;
  final bool isLoading;
  final bool isEditing;
  final String? error;

  const ProfileState({
    required this.personalInfo,
    this.isLoading = false,
    this.isEditing = false,
    this.error,
  });

  ProfileState copyWith({
    StudentPersonalInfo? personalInfo,
    bool? isLoading,
    bool? isEditing,
    String? error,
  }) {
    return ProfileState(
      personalInfo: personalInfo ?? this.personalInfo,
      isLoading: isLoading ?? this.isLoading,
      isEditing: isEditing ?? this.isEditing,
      error: error,
    );
  }
}

/// Profile state notifier
class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier()
      : super(ProfileState(personalInfo: StudentPersonalInfo.empty())) {
    _loadProfileData();
  }

  static const String _profileKeyPrefix = 'student_profile_data';
  static const String _currentAccountKey = 'selectedAccountName';

  /// Get account-specific profile key
  String _getProfileKey(String accountName) {
    return '${_profileKeyPrefix}_$accountName';
  }

  /// Get current account name from SharedPreferences
  Future<String?> _getCurrentAccountName() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_currentAccountKey);
    } catch (e) {
      return null;
    }
  }

  /// Load profile data from SharedPreferences for current account
  Future<void> _loadProfileData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        // No account selected, use default data
        final mockData = _createMockData();
        state = state.copyWith(
          personalInfo: mockData,
          isLoading: false,
        );
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final profileKey = _getProfileKey(currentAccount);
      final profileJson = prefs.getString(profileKey);

      if (profileJson != null) {
        final personalInfo = StudentPersonalInfo.fromJsonString(profileJson);
        state = state.copyWith(
          personalInfo: personalInfo,
          isLoading: false,
        );
      } else {
        // Load account-specific mock data for demonstration
        final mockData = _createMockDataForAccount(currentAccount);
        state = state.copyWith(
          personalInfo: mockData,
          isLoading: false,
        );
      }
    } on FormatException catch (_) {
      // Handle JSON parsing errors
      final currentAccount = await _getCurrentAccountName();
      final mockData = _createMockDataForAccount(currentAccount ?? 'Unknown');
      state = state.copyWith(
        personalInfo: mockData,
        isLoading: false,
        error:
            'Profile data was corrupted and has been reset to default values.',
      );
    } catch (e) {
      // Handle SharedPreferences or other errors with fallback
      final currentAccount = await _getCurrentAccountName();
      final mockData = _createMockDataForAccount(currentAccount ?? 'Unknown');
      state = state.copyWith(
        personalInfo: mockData,
        isLoading: false,
        error:
            'Failed to load saved profile data. Using default values. Error: ${e.toString()}',
      );
    }
  }

  /// Create mock data for demonstration (legacy method)
  StudentPersonalInfo _createMockData() {
    return _createMockDataForAccount('Arjun Sharma');
  }

  /// Create account-specific mock data for demonstration
  StudentPersonalInfo _createMockDataForAccount(String accountName) {
    // Get account info from available accounts
    final accountInfo = AccountDataHelper.getAccountByName(accountName);

    if (accountInfo != null) {
      // Create realistic data based on the account
      switch (accountName) {
        case 'Pratibha':
          return const StudentPersonalInfo(
            studentId: 'STU001',
            name: 'Pratibha',
            className: 'X B',
            rollNumber: '12',
            email: 'pratibha.student@digischool.edu',
            phone: '+91 9876543210',
            address: '45 Green Park, New Delhi, India',
            dateOfBirth: '2008-03-15',
            parentName: 'Rajesh Kumar',
            parentPhone: '+91 9876543211',
            parentEmail: 'rajesh.kumar@example.com',
            emergencyContact: '+91 9876543212',
            bloodGroup: 'A+',
            admissionDate: '2023-04-01',
          );
        case 'Aman Khanna':
          return const StudentPersonalInfo(
            studentId: 'STU002',
            name: 'Aman Khanna',
            className: 'X B',
            rollNumber: '08',
            email: 'aman.khanna@digischool.edu',
            phone: '+91 9876543220',
            address: '78 Sector 15, Noida, India',
            dateOfBirth: '2008-07-22',
            parentName: 'Suresh Khanna',
            parentPhone: '+91 9876543221',
            parentEmail: 'suresh.khanna@example.com',
            emergencyContact: '+91 9876543222',
            bloodGroup: 'B+',
            admissionDate: '2023-04-01',
          );
        case 'Aryan Khanna':
          return const StudentPersonalInfo(
            studentId: 'STU003',
            name: 'Aryan Khanna',
            className: 'VI B',
            rollNumber: '15',
            email: 'aryan.khanna@digischool.edu',
            phone: '+91 9876543230',
            address: '78 Sector 15, Noida, India',
            dateOfBirth: '2012-11-10',
            parentName: 'Suresh Khanna',
            parentPhone: '+91 9876543221',
            parentEmail: 'suresh.khanna@example.com',
            emergencyContact: '+91 9876543222',
            bloodGroup: 'B+',
            admissionDate: '2023-04-01',
          );
        default:
          return StudentPersonalInfo(
            studentId: 'STU999',
            name: accountName,
            className: accountInfo.className,
            rollNumber: '01',
            email:
                '${accountName.toLowerCase().replaceAll(' ', '.')}@digischool.edu',
            phone: '+91 9876543200',
            address: 'Default Address, India',
            dateOfBirth: '2008-01-01',
            parentName: 'Parent Name',
            parentPhone: '+91 9876543201',
            parentEmail: 'parent@example.com',
            emergencyContact: '+91 9876543202',
            bloodGroup: 'O+',
            admissionDate: '2023-04-01',
          );
      }
    }

    // Fallback for unknown accounts
    return StudentPersonalInfo(
      studentId: 'STU999',
      name: accountName,
      className: 'Unknown',
      rollNumber: '01',
      email: '${accountName.toLowerCase().replaceAll(' ', '.')}@digischool.edu',
      phone: '+91 9876543200',
      address: 'Default Address, India',
      dateOfBirth: '2008-01-01',
      parentName: 'Parent Name',
      parentPhone: '+91 9876543201',
      parentEmail: 'parent@example.com',
      emergencyContact: '+91 9876543202',
      bloodGroup: 'O+',
      admissionDate: '2023-04-01',
    );
  }

  /// Save profile data to SharedPreferences for current account
  Future<bool> saveProfileData(StudentPersonalInfo personalInfo) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'No account selected. Please select an account first.',
        );
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      final profileKey = _getProfileKey(currentAccount);

      // Try to save with retry mechanism
      bool saveSuccess = false;
      int retryCount = 0;
      const maxRetries = 3;

      while (!saveSuccess && retryCount < maxRetries) {
        try {
          await prefs.setString(profileKey, personalInfo.toJsonString());
          saveSuccess = true;
        } catch (e) {
          retryCount++;
          if (retryCount >= maxRetries) {
            rethrow;
          }
          // Wait before retry
          await Future.delayed(Duration(milliseconds: 100 * retryCount));
        }
      }

      state = state.copyWith(
        personalInfo: personalInfo,
        isLoading: false,
        isEditing: false,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error:
            'Failed to save profile data after multiple attempts. Please try again. Error: ${e.toString()}',
      );
      return false;
    }
  }

  /// Update personal information
  void updatePersonalInfo(StudentPersonalInfo personalInfo) {
    state = state.copyWith(personalInfo: personalInfo);
  }

  /// Toggle editing mode
  void toggleEditMode() {
    state = state.copyWith(isEditing: !state.isEditing);
  }

  /// Set editing mode
  void setEditMode(bool isEditing) {
    state = state.copyWith(isEditing: isEditing);
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Reload profile data
  Future<void> reloadProfile() async {
    await _loadProfileData();
  }

  /// Switch to a different account and load its profile data
  Future<void> switchAccount(String accountName) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currentAccountKey, accountName);

      // Load profile data for the new account
      await _loadProfileData();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to switch account: ${e.toString()}',
      );
    }
  }

  /// Clear profile data for current account (used during logout)
  Future<bool> clearProfileData({bool clearAllAccounts = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (clearAllAccounts) {
        // Clear data for all accounts
        final availableAccounts = AccountDataHelper.getAvailableAccounts();
        for (final account in availableAccounts) {
          final profileKey = _getProfileKey(account.name);
          await prefs.remove(profileKey);
        }
      } else {
        // Clear data for current account only
        final currentAccount = await _getCurrentAccountName();
        if (currentAccount != null) {
          final profileKey = _getProfileKey(currentAccount);
          await prefs.remove(profileKey);
        }
      }

      // Reset state to empty
      state = state.copyWith(
        personalInfo: StudentPersonalInfo.empty(),
        isLoading: false,
        isEditing: false,
        error: null,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to clear profile data: ${e.toString()}',
      );
      return false;
    }
  }

  /// Get all stored profile data for account switching
  Future<Map<String, StudentPersonalInfo>> getAllAccountProfiles() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final availableAccounts = AccountDataHelper.getAvailableAccounts();
      final profiles = <String, StudentPersonalInfo>{};

      for (final account in availableAccounts) {
        final profileKey = _getProfileKey(account.name);
        final profileJson = prefs.getString(profileKey);

        if (profileJson != null) {
          try {
            profiles[account.name] =
                StudentPersonalInfo.fromJsonString(profileJson);
          } catch (e) {
            // If profile data is corrupted, use mock data
            profiles[account.name] = _createMockDataForAccount(account.name);
          }
        } else {
          // No saved data, use mock data
          profiles[account.name] = _createMockDataForAccount(account.name);
        }
      }

      return profiles;
    } catch (e) {
      return {};
    }
  }
}

/// Profile provider
final profileProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier();
});

/// Convenience providers for specific data
final personalInfoProvider = Provider<StudentPersonalInfo>((ref) {
  return ref.watch(profileProvider).personalInfo;
});

final isProfileLoadingProvider = Provider<bool>((ref) {
  return ref.watch(profileProvider).isLoading;
});

final isProfileEditingProvider = Provider<bool>((ref) {
  return ref.watch(profileProvider).isEditing;
});

final profileErrorProvider = Provider<String?>((ref) {
  return ref.watch(profileProvider).error;
});

/// State for notification settings management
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

/// Notification settings state notifier
class NotificationSettingsNotifier
    extends StateNotifier<NotificationSettingsState> {
  NotificationSettingsNotifier()
      : super(NotificationSettingsState(
            settings: NotificationSettings.defaultSettings())) {
    _loadNotificationSettings();
  }

  static const String _notificationSettingsKeyPrefix = 'notification_settings';
  static const String _currentAccountKey = 'selectedAccountName';

  /// Get account-specific notification settings key
  String _getNotificationSettingsKey(String accountName) {
    return '${_notificationSettingsKeyPrefix}_$accountName';
  }

  /// Get current account name from SharedPreferences
  Future<String?> _getCurrentAccountName() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_currentAccountKey);
    } catch (e) {
      return null;
    }
  }

  /// Load notification settings from SharedPreferences for current account
  Future<void> _loadNotificationSettings() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        // No account selected, use default settings
        state = state.copyWith(
          settings: NotificationSettings.defaultSettings(),
          isLoading: false,
        );
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final settingsKey = _getNotificationSettingsKey(currentAccount);
      final settingsJson = prefs.getString(settingsKey);

      if (settingsJson != null) {
        final settings = NotificationSettings.fromJsonString(settingsJson);
        state = state.copyWith(
          settings: settings,
          isLoading: false,
        );
      } else {
        // Use default settings
        state = state.copyWith(
          settings: NotificationSettings.defaultSettings(),
          isLoading: false,
        );
      }
    } on FormatException catch (_) {
      // Handle JSON parsing errors
      state = state.copyWith(
        settings: NotificationSettings.defaultSettings(),
        isLoading: false,
        error:
            'Notification settings were corrupted and have been reset to defaults.',
      );
    } catch (e) {
      // Handle SharedPreferences or other errors with fallback
      state = state.copyWith(
        settings: NotificationSettings.defaultSettings(),
        isLoading: false,
        error:
            'Failed to load notification settings. Using defaults. Error: ${e.toString()}',
      );
    }
  }

  /// Save notification settings to SharedPreferences for current account
  Future<bool> _saveNotificationSettings(NotificationSettings settings) async {
    try {
      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        state = state.copyWith(
          error: 'No account selected. Please select an account first.',
        );
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      final settingsKey = _getNotificationSettingsKey(currentAccount);

      // Try to save with retry mechanism
      bool saveSuccess = false;
      int retryCount = 0;
      const maxRetries = 3;

      while (!saveSuccess && retryCount < maxRetries) {
        try {
          await prefs.setString(settingsKey, settings.toJsonString());
          saveSuccess = true;
        } catch (e) {
          retryCount++;
          if (retryCount >= maxRetries) {
            rethrow;
          }
          // Wait before retry
          await Future.delayed(Duration(milliseconds: 100 * retryCount));
        }
      }

      return true;
    } catch (e) {
      state = state.copyWith(
        error:
            'Failed to save notification settings after multiple attempts: ${e.toString()}',
      );
      return false;
    }
  }

  /// Update a specific notification setting
  Future<void> updateSetting(String settingName, bool value) async {
    NotificationSettings updatedSettings;

    switch (settingName) {
      case 'homeworkReminders':
        updatedSettings = state.settings.copyWith(homeworkReminders: value);
        break;
      case 'examNotifications':
        updatedSettings = state.settings.copyWith(examNotifications: value);
        break;
      case 'resultAlerts':
        updatedSettings = state.settings.copyWith(resultAlerts: value);
        break;
      case 'feeReminders':
        updatedSettings = state.settings.copyWith(feeReminders: value);
        break;
      case 'noticeUpdates':
        updatedSettings = state.settings.copyWith(noticeUpdates: value);
        break;
      case 'messageNotifications':
        updatedSettings = state.settings.copyWith(messageNotifications: value);
        break;
      case 'announcementAlerts':
        updatedSettings = state.settings.copyWith(announcementAlerts: value);
        break;
      case 'systemUpdates':
        updatedSettings = state.settings.copyWith(systemUpdates: value);
        break;
      case 'maintenanceAlerts':
        updatedSettings = state.settings.copyWith(maintenanceAlerts: value);
        break;
      case 'pushNotifications':
        updatedSettings = state.settings.copyWith(pushNotifications: value);
        break;
      case 'emailNotifications':
        updatedSettings = state.settings.copyWith(emailNotifications: value);
        break;
      case 'smsNotifications':
        updatedSettings = state.settings.copyWith(smsNotifications: value);
        break;
      default:
        return;
    }

    // Update state immediately for responsive UI
    state = state.copyWith(settings: updatedSettings);

    // Save to SharedPreferences
    await _saveNotificationSettings(updatedSettings);
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Reload notification settings
  Future<void> reloadSettings() async {
    await _loadNotificationSettings();
  }

  /// Switch to a different account and load its notification settings
  Future<void> switchAccount(String accountName) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _loadNotificationSettings();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to switch account: ${e.toString()}',
      );
    }
  }

  /// Clear notification settings for current account (used during logout)
  Future<bool> clearNotificationSettings(
      {bool clearAllAccounts = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (clearAllAccounts) {
        // Clear settings for all accounts
        final availableAccounts = AccountDataHelper.getAvailableAccounts();
        for (final account in availableAccounts) {
          final settingsKey = _getNotificationSettingsKey(account.name);
          await prefs.remove(settingsKey);
        }
      } else {
        // Clear settings for current account only
        final currentAccount = await _getCurrentAccountName();
        if (currentAccount != null) {
          final settingsKey = _getNotificationSettingsKey(currentAccount);
          await prefs.remove(settingsKey);
        }
      }

      // Reset state to defaults
      state = state.copyWith(
        settings: NotificationSettings.defaultSettings(),
        isLoading: false,
        error: null,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to clear notification settings: ${e.toString()}',
      );
      return false;
    }
  }
}

/// Notification settings provider
final notificationSettingsProvider = StateNotifierProvider<
    NotificationSettingsNotifier, NotificationSettingsState>((ref) {
  return NotificationSettingsNotifier();
});

/// Convenience providers for notification settings
final notificationSettingsDataProvider = Provider<NotificationSettings>((ref) {
  return ref.watch(notificationSettingsProvider).settings;
});

final isNotificationSettingsLoadingProvider = Provider<bool>((ref) {
  return ref.watch(notificationSettingsProvider).isLoading;
});

final notificationSettingsErrorProvider = Provider<String?>((ref) {
  return ref.watch(notificationSettingsProvider).error;
});

/// State for privacy settings management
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

/// Privacy settings state notifier
class PrivacySettingsNotifier extends StateNotifier<PrivacySettingsState> {
  PrivacySettingsNotifier()
      : super(
            PrivacySettingsState(settings: PrivacySettings.defaultSettings())) {
    _loadPrivacySettings();
  }

  static const String _privacySettingsKeyPrefix = 'privacy_settings';
  static const String _currentAccountKey = 'selectedAccountName';

  /// Get account-specific privacy settings key
  String _getPrivacySettingsKey(String accountName) {
    return '${_privacySettingsKeyPrefix}_$accountName';
  }

  /// Get current account name from SharedPreferences
  Future<String?> _getCurrentAccountName() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_currentAccountKey);
    } catch (e) {
      return null;
    }
  }

  /// Load privacy settings from SharedPreferences for current account
  Future<void> _loadPrivacySettings() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        // No account selected, use default settings
        state = state.copyWith(
          settings: PrivacySettings.defaultSettings(),
          isLoading: false,
        );
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final settingsKey = _getPrivacySettingsKey(currentAccount);
      final settingsJson = prefs.getString(settingsKey);

      if (settingsJson != null) {
        final settings = PrivacySettings.fromJsonString(settingsJson);
        state = state.copyWith(
          settings: settings,
          isLoading: false,
        );
      } else {
        // Use default settings
        state = state.copyWith(
          settings: PrivacySettings.defaultSettings(),
          isLoading: false,
        );
      }
    } on FormatException catch (_) {
      // Handle JSON parsing errors
      state = state.copyWith(
        settings: PrivacySettings.defaultSettings(),
        isLoading: false,
        error:
            'Privacy settings were corrupted and have been reset to defaults.',
      );
    } catch (e) {
      // Handle SharedPreferences or other errors with fallback
      state = state.copyWith(
        settings: PrivacySettings.defaultSettings(),
        isLoading: false,
        error:
            'Failed to load privacy settings. Using defaults. Error: ${e.toString()}',
      );
    }
  }

  /// Save privacy settings to SharedPreferences for current account
  Future<bool> _savePrivacySettings(PrivacySettings settings) async {
    try {
      final currentAccount = await _getCurrentAccountName();
      if (currentAccount == null) {
        state = state.copyWith(
          error: 'No account selected. Please select an account first.',
        );
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      final settingsKey = _getPrivacySettingsKey(currentAccount);

      // Try to save with retry mechanism
      bool saveSuccess = false;
      int retryCount = 0;
      const maxRetries = 3;

      while (!saveSuccess && retryCount < maxRetries) {
        try {
          await prefs.setString(settingsKey, settings.toJsonString());
          saveSuccess = true;
        } catch (e) {
          retryCount++;
          if (retryCount >= maxRetries) {
            rethrow;
          }
          // Wait before retry
          await Future.delayed(Duration(milliseconds: 100 * retryCount));
        }
      }

      return true;
    } catch (e) {
      state = state.copyWith(
        error:
            'Failed to save privacy settings after multiple attempts: ${e.toString()}',
      );
      return false;
    }
  }

  /// Update a specific privacy setting
  Future<void> updateSetting(String settingName, dynamic value) async {
    PrivacySettings updatedSettings;

    switch (settingName) {
      case 'analyticsEnabled':
        updatedSettings =
            state.settings.copyWith(analyticsEnabled: value as bool);
        break;
      case 'crashReportingEnabled':
        updatedSettings =
            state.settings.copyWith(crashReportingEnabled: value as bool);
        break;
      case 'dataSharing':
        updatedSettings = state.settings.copyWith(dataSharing: value as bool);
        break;
      case 'locationTracking':
        updatedSettings =
            state.settings.copyWith(locationTracking: value as bool);
        break;
      case 'sessionTimeoutMinutes':
        updatedSettings =
            state.settings.copyWith(sessionTimeoutMinutes: value as int);
        break;
      case 'biometricAuth':
        updatedSettings = state.settings.copyWith(biometricAuth: value as bool);
        break;
      case 'autoLogout':
        updatedSettings = state.settings.copyWith(autoLogout: value as bool);
        break;
      case 'clearCacheOnLogout':
        updatedSettings =
            state.settings.copyWith(clearCacheOnLogout: value as bool);
        break;
      case 'personalizedAds':
        updatedSettings =
            state.settings.copyWith(personalizedAds: value as bool);
        break;
      case 'thirdPartyIntegration':
        updatedSettings =
            state.settings.copyWith(thirdPartyIntegration: value as bool);
        break;
      default:
        return;
    }

    // Update state immediately for responsive UI
    state = state.copyWith(settings: updatedSettings);

    // Save to SharedPreferences
    await _savePrivacySettings(updatedSettings);
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Reload privacy settings
  Future<void> reloadSettings() async {
    await _loadPrivacySettings();
  }

  /// Switch to a different account and load its privacy settings
  Future<void> switchAccount(String accountName) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _loadPrivacySettings();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to switch account: ${e.toString()}',
      );
    }
  }

  /// Clear privacy settings for current account (used during logout)
  Future<bool> clearPrivacySettings({bool clearAllAccounts = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (clearAllAccounts) {
        // Clear settings for all accounts
        final availableAccounts = AccountDataHelper.getAvailableAccounts();
        for (final account in availableAccounts) {
          final settingsKey = _getPrivacySettingsKey(account.name);
          await prefs.remove(settingsKey);
        }
      } else {
        // Clear settings for current account only
        final currentAccount = await _getCurrentAccountName();
        if (currentAccount != null) {
          final settingsKey = _getPrivacySettingsKey(currentAccount);
          await prefs.remove(settingsKey);
        }
      }

      // Reset state to defaults
      state = state.copyWith(
        settings: PrivacySettings.defaultSettings(),
        isLoading: false,
        error: null,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to clear privacy settings: ${e.toString()}',
      );
      return false;
    }
  }
}

/// Privacy settings provider
final privacySettingsProvider =
    StateNotifierProvider<PrivacySettingsNotifier, PrivacySettingsState>((ref) {
  return PrivacySettingsNotifier();
});

/// Convenience providers for privacy settings
final privacySettingsDataProvider = Provider<PrivacySettings>((ref) {
  return ref.watch(privacySettingsProvider).settings;
});

final isPrivacySettingsLoadingProvider = Provider<bool>((ref) {
  return ref.watch(privacySettingsProvider).isLoading;
});

final privacySettingsErrorProvider = Provider<String?>((ref) {
  return ref.watch(privacySettingsProvider).error;
});
