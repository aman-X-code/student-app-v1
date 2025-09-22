import 'package:flutter/material.dart';

/// Utility class for handling student avatars based on gender
class AvatarUtils {
  /// Map of student names to their gender
  static const Map<String, String> _studentGenderMap = {
    'Pratibha': 'female',
    'Aman Khanna': 'male',
    'Aryan Khanna': 'male',
  };

  /// Get the gender of a student by name
  static String getStudentGender(String studentName) {
    return _studentGenderMap[studentName] ??
        'male'; // Default to male if unknown
  }

  /// Get the appropriate avatar asset path based on student gender
  static String getAvatarAssetPath(String studentName) {
    final gender = getStudentGender(studentName);
    final path = 'assets/images/$gender.png';
    return path;
  }

  /// Build a gender-appropriate avatar widget
  static Widget buildGenderAvatar({
    required String studentName,
    required double radius,
    BoxBorder? border,
    Color? backgroundColor,
  }) {
    final avatarPath = getAvatarAssetPath(studentName);

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: CircleAvatar(
        radius: radius - 2,
        backgroundImage: AssetImage(avatarPath),
        onBackgroundImageError: (exception, stackTrace) {
          // Silent fallback
        },
        child: Icon(
          Icons.person,
          size: radius * 0.6,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }

  /// Alternative method using Image.asset for better error handling
  static Widget buildGenderAvatarWithImageAsset({
    required String studentName,
    required double radius,
    Color? backgroundColor,
  }) {
    final avatarPath = getAvatarAssetPath(studentName);

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: ClipOval(
        child: Image.asset(
          avatarPath,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholderAvatar(radius);
          },
        ),
      ),
    );
  }

  /// Ultra-simple method that should definitely work
  static Widget buildSimpleAvatar({
    required String studentName,
    required double radius,
    Color? backgroundColor,
  }) {
    final gender = getStudentGender(studentName);
    final imagePath = 'assets/images/$gender.png';

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? Colors.grey.shade200,
      backgroundImage: AssetImage(imagePath),
    );
  }

  /// Build a placeholder avatar when the gender image fails to load
  static Widget _buildPlaceholderAvatar(double radius) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade300,
      ),
      child: Icon(
        Icons.person,
        size: radius,
        color: Colors.grey.shade600,
      ),
    );
  }

  /// Check if a student is female
  static bool isFemale(String studentName) {
    return getStudentGender(studentName) == 'female';
  }

  /// Check if a student is male
  static bool isMale(String studentName) {
    return getStudentGender(studentName) == 'male';
  }
}
