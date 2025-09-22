// lib/core/providers/media_viewer_provider.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/media_item_model.dart';

final mediaViewerProvider = Provider<Map<String, List<MediaItem>>>((ref) {
  final allItems = [
    const MediaItem(
      type: 'document',
      name: 'Math_Solutions_Ch3.pdf',
      sender: 'Mrs. Smith',
      date: '2 days ago',
      icon: Icons.picture_as_pdf,
      color: Colors.red,
    ),
    const MediaItem(
      type: 'video',
      name: 'Quadratic_Equations_Explained.mp4',
      sender: 'Mrs. Smith',
      date: '1 day ago',
      thumbnail: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=300',
      icon: Icons.play_circle,
      color: Colors.blue,
    ),
    const MediaItem(
      type: 'image',
      name: 'Lab_Diagram.jpg',
      sender: 'Dr. Johnson',
      date: '3 hours ago',
      thumbnail: 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=300',
      icon: Icons.image,
      color: Colors.green,
    ),
    const MediaItem(
      type: 'link',
      name: 'Khan Academy - Algebra Basics',
      sender: 'Mrs. Smith',
      date: '1 hour ago',
      url: 'https://khanacademy.org/algebra',
      icon: Icons.link,
      color: Colors.purple,
    ),
    const MediaItem(
      type: 'document',
      name: 'Science_Lab_Manual.pdf',
      sender: 'Dr. Johnson',
      date: '1 week ago',
      icon: Icons.description,
      color: Colors.orange,
    ),
  ];

  return {
    'All': allItems,
    'Documents': allItems.where((i) => i.type == 'document').toList(),
    'Videos': allItems.where((i) => i.type == 'video').toList(),
    'Links': allItems.where((i) => i.type == 'link').toList(),
  };
});