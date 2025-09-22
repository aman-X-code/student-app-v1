class AccountInfo {
  final String name;
  final String className;
  final String avatarUrl;
  final bool isSelected;

  const AccountInfo({
    required this.name,
    required this.className,
    required this.avatarUrl,
    this.isSelected = false,
  });

  // Create AccountInfo from existing dashboard student data structure
  factory AccountInfo.fromMap(Map<String, String> studentMap,
      {bool isSelected = false}) {
    return AccountInfo(
      name: studentMap['name'] ?? '',
      className: studentMap['class'] ?? '',
      avatarUrl: studentMap['avatarUrl'] ?? '',
      isSelected: isSelected,
    );
  }

  // Convert back to Map format for compatibility with existing code
  Map<String, String> toMap() {
    return {
      'name': name,
      'class': className,
      'avatarUrl': avatarUrl,
    };
  }

  // Create a copy with updated selection state
  AccountInfo copyWith({
    String? name,
    String? className,
    String? avatarUrl,
    bool? isSelected,
  }) {
    return AccountInfo(
      name: name ?? this.name,
      className: className ?? this.className,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AccountInfo &&
        other.name == name &&
        other.className == className &&
        other.avatarUrl == avatarUrl &&
        other.isSelected == isSelected;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        className.hashCode ^
        avatarUrl.hashCode ^
        isSelected.hashCode;
  }

  @override
  String toString() {
    return 'AccountInfo(name: $name, className: $className, avatarUrl: $avatarUrl, isSelected: $isSelected)';
  }
}

// Utility class to manage account data
class AccountDataHelper {
  // Extract existing student accounts from dashboard format
  static final List<Map<String, String>> dashboardStudents = [
    {
      'name': 'Pratibha',
      'class': 'X B',
      'avatarUrl': 'assets/images/female.png'
    },
    {
      'name': 'Aman Khanna',
      'class': 'X B',
      'avatarUrl': 'assets/images/male.png'
    },
    {
      'name': 'Aryan Khanna',
      'class': 'VI B',
      'avatarUrl': 'assets/images/male.png'
    },
  ];

  // Convert dashboard student data to AccountInfo list
  static List<AccountInfo> getAvailableAccounts() {
    return dashboardStudents
        .map((student) => AccountInfo.fromMap(student))
        .toList();
  }

  // Get account by name
  static AccountInfo? getAccountByName(String name) {
    try {
      final studentMap = dashboardStudents.firstWhere(
        (student) => student['name'] == name,
      );
      return AccountInfo.fromMap(studentMap);
    } catch (e) {
      return null;
    }
  }
}
