// lib/core/models/media_item_model.dart

import 'package:flutter/material.dart';

class MediaItem {
  final String type;
  final String name;
  final String sender;
  final String date;
  final IconData icon;
  final Color color;
  final String? thumbnail;
  final String? url;

  const MediaItem({
    required this.type,
    required this.name,
    required this.sender,
    required this.date,
    required this.icon,
    required this.color,
    this.thumbnail,
    this.url,
  });
}