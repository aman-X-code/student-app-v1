import 'dart:convert';

/// Model for student personal information
class StudentPersonalInfo {
  final String studentId;
  final String name;
  final String className;
  final String rollNumber;
  final String email;
  final String phone;
  final String address;
  final String dateOfBirth;
  final String parentName;
  final String parentPhone;
  final String parentEmail;
  final String emergencyContact;
  final String bloodGroup;
  final String admissionDate;

  const StudentPersonalInfo({
    required this.studentId,
    required this.name,
    required this.className,
    required this.rollNumber,
    required this.email,
    required this.phone,
    required this.address,
    required this.dateOfBirth,
    required this.parentName,
    required this.parentPhone,
    required this.parentEmail,
    required this.emergencyContact,
    required this.bloodGroup,
    required this.admissionDate,
  });

  /// Create a copy with updated fields
  StudentPersonalInfo copyWith({
    String? studentId,
    String? name,
    String? className,
    String? rollNumber,
    String? email,
    String? phone,
    String? address,
    String? dateOfBirth,
    String? parentName,
    String? parentPhone,
    String? parentEmail,
    String? emergencyContact,
    String? bloodGroup,
    String? admissionDate,
  }) {
    return StudentPersonalInfo(
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      className: className ?? this.className,
      rollNumber: rollNumber ?? this.rollNumber,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      parentEmail: parentEmail ?? this.parentEmail,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      admissionDate: admissionDate ?? this.admissionDate,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'name': name,
      'className': className,
      'rollNumber': rollNumber,
      'email': email,
      'phone': phone,
      'address': address,
      'dateOfBirth': dateOfBirth,
      'parentName': parentName,
      'parentPhone': parentPhone,
      'parentEmail': parentEmail,
      'emergencyContact': emergencyContact,
      'bloodGroup': bloodGroup,
      'admissionDate': admissionDate,
    };
  }

  /// Create from JSON
  factory StudentPersonalInfo.fromJson(Map<String, dynamic> json) {
    return StudentPersonalInfo(
      studentId: json['studentId'] ?? '',
      name: json['name'] ?? '',
      className: json['className'] ?? '',
      rollNumber: json['rollNumber'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
      parentName: json['parentName'] ?? '',
      parentPhone: json['parentPhone'] ?? '',
      parentEmail: json['parentEmail'] ?? '',
      emergencyContact: json['emergencyContact'] ?? '',
      bloodGroup: json['bloodGroup'] ?? '',
      admissionDate: json['admissionDate'] ?? '',
    );
  }

  /// Convert to JSON string
  String toJsonString() => jsonEncode(toJson());

  /// Create from JSON string
  factory StudentPersonalInfo.fromJsonString(String jsonString) {
    return StudentPersonalInfo.fromJson(jsonDecode(jsonString));
  }

  /// Create default/empty instance
  factory StudentPersonalInfo.empty() {
    return const StudentPersonalInfo(
      studentId: '',
      name: '',
      className: '',
      rollNumber: '',
      email: '',
      phone: '',
      address: '',
      dateOfBirth: '',
      parentName: '',
      parentPhone: '',
      parentEmail: '',
      emergencyContact: '',
      bloodGroup: '',
      admissionDate: '',
    );
  }

  /// Validation methods
  bool get isValid {
    return name.isNotEmpty &&
        className.isNotEmpty &&
        rollNumber.isNotEmpty &&
        email.isNotEmpty &&
        phone.isNotEmpty;
  }

  String? validateName() {
    if (name.trim().isEmpty) {
      return 'Name is required';
    }
    if (name.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  String? validateEmail() {
    if (email.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? validatePhone() {
    if (phone.trim().isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^[+]?[0-9]{10,15}$');
    if (!phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[\s-()]'), ''))) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? validateRollNumber() {
    if (rollNumber.trim().isEmpty) {
      return 'Roll number is required';
    }
    return null;
  }

  String? validateClassName() {
    if (className.trim().isEmpty) {
      return 'Class is required';
    }
    return null;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StudentPersonalInfo &&
        other.studentId == studentId &&
        other.name == name &&
        other.className == className &&
        other.rollNumber == rollNumber &&
        other.email == email &&
        other.phone == phone &&
        other.address == address &&
        other.dateOfBirth == dateOfBirth &&
        other.parentName == parentName &&
        other.parentPhone == parentPhone &&
        other.parentEmail == parentEmail &&
        other.emergencyContact == emergencyContact &&
        other.bloodGroup == bloodGroup &&
        other.admissionDate == admissionDate;
  }

  @override
  int get hashCode {
    return Object.hash(
      studentId,
      name,
      className,
      rollNumber,
      email,
      phone,
      address,
      dateOfBirth,
      parentName,
      parentPhone,
      parentEmail,
      emergencyContact,
      bloodGroup,
      admissionDate,
    );
  }

  @override
  String toString() {
    return 'StudentPersonalInfo(studentId: $studentId, name: $name, className: $className, rollNumber: $rollNumber)';
  }
}

/// Model for notification settings
class NotificationSettings {
  // Academic notifications
  final bool homeworkReminders;
  final bool examNotifications;
  final bool resultAlerts;

  // Administrative notifications
  final bool feeReminders;
  final bool noticeUpdates;

  // Communication notifications
  final bool messageNotifications;
  final bool announcementAlerts;

  // System notifications
  final bool systemUpdates;
  final bool maintenanceAlerts;

  // Notification channels
  final bool pushNotifications;
  final bool emailNotifications;
  final bool smsNotifications;

  const NotificationSettings({
    // Academic defaults
    this.homeworkReminders = true,
    this.examNotifications = true,
    this.resultAlerts = true,

    // Administrative defaults
    this.feeReminders = true,
    this.noticeUpdates = true,

    // Communication defaults
    this.messageNotifications = true,
    this.announcementAlerts = true,

    // System defaults
    this.systemUpdates = false,
    this.maintenanceAlerts = true,

    // Channel defaults
    this.pushNotifications = true,
    this.emailNotifications = false,
    this.smsNotifications = false,
  });

  /// Create a copy with updated fields
  NotificationSettings copyWith({
    bool? homeworkReminders,
    bool? examNotifications,
    bool? resultAlerts,
    bool? feeReminders,
    bool? noticeUpdates,
    bool? messageNotifications,
    bool? announcementAlerts,
    bool? systemUpdates,
    bool? maintenanceAlerts,
    bool? pushNotifications,
    bool? emailNotifications,
    bool? smsNotifications,
  }) {
    return NotificationSettings(
      homeworkReminders: homeworkReminders ?? this.homeworkReminders,
      examNotifications: examNotifications ?? this.examNotifications,
      resultAlerts: resultAlerts ?? this.resultAlerts,
      feeReminders: feeReminders ?? this.feeReminders,
      noticeUpdates: noticeUpdates ?? this.noticeUpdates,
      messageNotifications: messageNotifications ?? this.messageNotifications,
      announcementAlerts: announcementAlerts ?? this.announcementAlerts,
      systemUpdates: systemUpdates ?? this.systemUpdates,
      maintenanceAlerts: maintenanceAlerts ?? this.maintenanceAlerts,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'homeworkReminders': homeworkReminders,
      'examNotifications': examNotifications,
      'resultAlerts': resultAlerts,
      'feeReminders': feeReminders,
      'noticeUpdates': noticeUpdates,
      'messageNotifications': messageNotifications,
      'announcementAlerts': announcementAlerts,
      'systemUpdates': systemUpdates,
      'maintenanceAlerts': maintenanceAlerts,
      'pushNotifications': pushNotifications,
      'emailNotifications': emailNotifications,
      'smsNotifications': smsNotifications,
    };
  }

  /// Create from JSON
  factory NotificationSettings.fromJson(Map<String, dynamic> json) {
    return NotificationSettings(
      homeworkReminders: json['homeworkReminders'] ?? true,
      examNotifications: json['examNotifications'] ?? true,
      resultAlerts: json['resultAlerts'] ?? true,
      feeReminders: json['feeReminders'] ?? true,
      noticeUpdates: json['noticeUpdates'] ?? true,
      messageNotifications: json['messageNotifications'] ?? true,
      announcementAlerts: json['announcementAlerts'] ?? true,
      systemUpdates: json['systemUpdates'] ?? false,
      maintenanceAlerts: json['maintenanceAlerts'] ?? true,
      pushNotifications: json['pushNotifications'] ?? true,
      emailNotifications: json['emailNotifications'] ?? false,
      smsNotifications: json['smsNotifications'] ?? false,
    );
  }

  /// Convert to JSON string
  String toJsonString() => jsonEncode(toJson());

  /// Create from JSON string
  factory NotificationSettings.fromJsonString(String jsonString) {
    return NotificationSettings.fromJson(jsonDecode(jsonString));
  }

  /// Create default instance
  factory NotificationSettings.defaultSettings() {
    return const NotificationSettings();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationSettings &&
        other.homeworkReminders == homeworkReminders &&
        other.examNotifications == examNotifications &&
        other.resultAlerts == resultAlerts &&
        other.feeReminders == feeReminders &&
        other.noticeUpdates == noticeUpdates &&
        other.messageNotifications == messageNotifications &&
        other.announcementAlerts == announcementAlerts &&
        other.systemUpdates == systemUpdates &&
        other.maintenanceAlerts == maintenanceAlerts &&
        other.pushNotifications == pushNotifications &&
        other.emailNotifications == emailNotifications &&
        other.smsNotifications == smsNotifications;
  }

  @override
  int get hashCode {
    return Object.hash(
      homeworkReminders,
      examNotifications,
      resultAlerts,
      feeReminders,
      noticeUpdates,
      messageNotifications,
      announcementAlerts,
      systemUpdates,
      maintenanceAlerts,
      pushNotifications,
      emailNotifications,
      smsNotifications,
    );
  }

  @override
  String toString() {
    return 'NotificationSettings(push: $pushNotifications, email: $emailNotifications, sms: $smsNotifications)';
  }
}

/// Model for privacy and security settings
class PrivacySettings {
  // Data privacy settings
  final bool analyticsEnabled;
  final bool crashReportingEnabled;
  final bool dataSharing;
  final bool locationTracking;

  // Security settings
  final int sessionTimeoutMinutes;
  final bool biometricAuth;
  final bool autoLogout;
  final bool clearCacheOnLogout;

  // Additional privacy controls
  final bool personalizedAds;
  final bool thirdPartyIntegration;

  const PrivacySettings({
    // Data privacy defaults
    this.analyticsEnabled = false,
    this.crashReportingEnabled = true,
    this.dataSharing = false,
    this.locationTracking = false,

    // Security defaults
    this.sessionTimeoutMinutes = 30,
    this.biometricAuth = false,
    this.autoLogout = true,
    this.clearCacheOnLogout = false,

    // Additional privacy defaults
    this.personalizedAds = false,
    this.thirdPartyIntegration = false,
  });

  /// Create a copy with updated fields
  PrivacySettings copyWith({
    bool? analyticsEnabled,
    bool? crashReportingEnabled,
    bool? dataSharing,
    bool? locationTracking,
    int? sessionTimeoutMinutes,
    bool? biometricAuth,
    bool? autoLogout,
    bool? clearCacheOnLogout,
    bool? personalizedAds,
    bool? thirdPartyIntegration,
  }) {
    return PrivacySettings(
      analyticsEnabled: analyticsEnabled ?? this.analyticsEnabled,
      crashReportingEnabled:
          crashReportingEnabled ?? this.crashReportingEnabled,
      dataSharing: dataSharing ?? this.dataSharing,
      locationTracking: locationTracking ?? this.locationTracking,
      sessionTimeoutMinutes:
          sessionTimeoutMinutes ?? this.sessionTimeoutMinutes,
      biometricAuth: biometricAuth ?? this.biometricAuth,
      autoLogout: autoLogout ?? this.autoLogout,
      clearCacheOnLogout: clearCacheOnLogout ?? this.clearCacheOnLogout,
      personalizedAds: personalizedAds ?? this.personalizedAds,
      thirdPartyIntegration:
          thirdPartyIntegration ?? this.thirdPartyIntegration,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'analyticsEnabled': analyticsEnabled,
      'crashReportingEnabled': crashReportingEnabled,
      'dataSharing': dataSharing,
      'locationTracking': locationTracking,
      'sessionTimeoutMinutes': sessionTimeoutMinutes,
      'biometricAuth': biometricAuth,
      'autoLogout': autoLogout,
      'clearCacheOnLogout': clearCacheOnLogout,
      'personalizedAds': personalizedAds,
      'thirdPartyIntegration': thirdPartyIntegration,
    };
  }

  /// Create from JSON
  factory PrivacySettings.fromJson(Map<String, dynamic> json) {
    return PrivacySettings(
      analyticsEnabled: json['analyticsEnabled'] ?? false,
      crashReportingEnabled: json['crashReportingEnabled'] ?? true,
      dataSharing: json['dataSharing'] ?? false,
      locationTracking: json['locationTracking'] ?? false,
      sessionTimeoutMinutes: json['sessionTimeoutMinutes'] ?? 30,
      biometricAuth: json['biometricAuth'] ?? false,
      autoLogout: json['autoLogout'] ?? true,
      clearCacheOnLogout: json['clearCacheOnLogout'] ?? false,
      personalizedAds: json['personalizedAds'] ?? false,
      thirdPartyIntegration: json['thirdPartyIntegration'] ?? false,
    );
  }

  /// Convert to JSON string
  String toJsonString() => jsonEncode(toJson());

  /// Create from JSON string
  factory PrivacySettings.fromJsonString(String jsonString) {
    return PrivacySettings.fromJson(jsonDecode(jsonString));
  }

  /// Create default instance
  factory PrivacySettings.defaultSettings() {
    return const PrivacySettings();
  }

  /// Get session timeout options in minutes
  static List<int> get sessionTimeoutOptions => [5, 15, 30, 60, 120];

  /// Get session timeout display text
  String get sessionTimeoutDisplayText {
    if (sessionTimeoutMinutes < 60) {
      return '$sessionTimeoutMinutes minutes';
    } else {
      final hours = sessionTimeoutMinutes ~/ 60;
      return hours == 1 ? '1 hour' : '$hours hours';
    }
  }

  /// Validate session timeout
  bool get isValidSessionTimeout {
    return sessionTimeoutOptions.contains(sessionTimeoutMinutes);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrivacySettings &&
        other.analyticsEnabled == analyticsEnabled &&
        other.crashReportingEnabled == crashReportingEnabled &&
        other.dataSharing == dataSharing &&
        other.locationTracking == locationTracking &&
        other.sessionTimeoutMinutes == sessionTimeoutMinutes &&
        other.biometricAuth == biometricAuth &&
        other.autoLogout == autoLogout &&
        other.clearCacheOnLogout == clearCacheOnLogout &&
        other.personalizedAds == personalizedAds &&
        other.thirdPartyIntegration == thirdPartyIntegration;
  }

  @override
  int get hashCode {
    return Object.hash(
      analyticsEnabled,
      crashReportingEnabled,
      dataSharing,
      locationTracking,
      sessionTimeoutMinutes,
      biometricAuth,
      autoLogout,
      clearCacheOnLogout,
      personalizedAds,
      thirdPartyIntegration,
    );
  }

  @override
  String toString() {
    return 'PrivacySettings(analytics: $analyticsEnabled, crashReporting: $crashReportingEnabled, sessionTimeout: $sessionTimeoutDisplayText)';
  }
}
