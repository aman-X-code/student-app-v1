// lib/core/providers/multimedia_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/chat_model.dart';

final multimediaProvider =
    StateNotifierProvider<MultimediaNotifier, List<Chat>>((ref) {
  return MultimediaNotifier();
});

class MultimediaNotifier extends StateNotifier<List<Chat>> {
  MultimediaNotifier() : super(_getMockChats());

  static List<Chat> _getMockChats() {
    return [
      const Chat(
        groupName: 'Class X A',
        lastMessage: 'Math homework due tomorrow',
        sender: 'Mrs. Smith',
        time: '2:30 PM',
        unreadCount: 3,
        isGroup: true,
        // --- CORRECTED URL ---
        avatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
        chatType: 'class',
      ),
      const Chat(
        groupName: 'Class X A - Science',
        lastMessage: 'Lab report submission extended',
        sender: 'Dr. Johnson',
        time: '1:45 PM',
        unreadCount: 1,
        isGroup: true,
        // --- CORRECTED URL ---
        avatarUrl:
            'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=100',
        chatType: 'subject',
      ),
      const Chat(
        groupName: 'School Announcements',
        lastMessage: 'Sports day postponed to next week',
        sender: 'Principal',
        time: '11:20 AM',
        unreadCount: 0,
        isGroup: true,
        // --- CORRECTED URL ---
        avatarUrl:
            'https://images.unsplash.com/photo-1562774053-701939374585?w=100',
        chatType: 'school',
      ),
      const Chat(
        groupName: 'Class X A - English',
        lastMessage: 'Essay topics for next assignment',
        sender: 'Ms. Brown',
        time: '10:15 AM',
        unreadCount: 2,
        isGroup: true,
        // --- CORRECTED URL ---
        avatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
        chatType: 'subject',
      ),
      const Chat(
        groupName: 'Parent-Teacher Committee',
        lastMessage: 'Meeting scheduled for Friday',
        sender: 'Admin',
        time: '9:30 AM',
        unreadCount: 1,
        isGroup: true,
        // --- CORRECTED URL ---
        avatarUrl:
            'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=100',
        chatType: 'school',
      ),
    ];
  }
}
