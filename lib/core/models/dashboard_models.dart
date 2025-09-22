// lib/core/models/dashboard_models.dart

import 'package:flutter/material.dart';

class Announcement {
  final String id;
  final String category;
  final String title;
  final String date;
  final String content;
  final String iconAsset;

  const Announcement({
    required this.id,
    required this.category,
    required this.title,
    required this.date,
    required this.content,
    required this.iconAsset,
  });
}

class LiveUpdateItem {
  final String title;
  final String iconAsset;
  final int? notificationCount;
  final Widget? statusTag;

  const LiveUpdateItem({
    required this.title,
    required this.iconAsset,
    this.notificationCount,
    this.statusTag,
  });
}
