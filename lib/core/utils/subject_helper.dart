import 'package:flutter/material.dart';

// A record to hold the style information for a subject
typedef SubjectStyle = ({Color color, String imageAsset});

// The single source of truth for subject styles
class SubjectHelper {
  static SubjectStyle getStyle(String subject) {
    // Standardize the subject names for matching
    switch (subject.toUpperCase()) {
      case 'MATHS':
      case 'MATHEMATICS':
        return (
          color: Colors.blue.shade400, // User's requested color
          imageAsset: 'assets/icons/maths.png'
        );
      case 'HISTORY':
        return (
          color: Colors.brown.shade400, // User's requested color
          imageAsset: 'assets/icons/history.png'
        );
      case 'PHYSICS':
        return (
          color: Colors.purple.shade400, // User's requested color
          imageAsset: 'assets/icons/physics.png'
        );
      case 'BIOLOGY':
        return (
          color: Colors.green.shade400, // User's requested color
          imageAsset: 'assets/icons/biology.png'
        );
      case 'SPANISH':
        return (
          color: Colors.orange.shade400, // User's requested color
          imageAsset: 'assets/icons/spanish.png'
        );
      default:
        return (
          color: Colors.grey.shade400, // Default fallback color
          imageAsset: 'assets/icons/default_subject.png'
        );
    }
  }
}