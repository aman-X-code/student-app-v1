// lib/core/models/chat_model.dart

// A simple, immutable data model for a chat list item.
class Chat {
  final String groupName;
  final String lastMessage;
  final String sender;
  final String time;
  final int unreadCount;
  final bool isGroup;
  final String avatarUrl;
  final String chatType; // e.g., 'class', 'subject', 'school'

  const Chat({
    required this.groupName,
    required this.lastMessage,
    required this.sender,
    required this.time,
    required this.unreadCount,
    required this.isGroup,
    required this.avatarUrl,
    required this.chatType,
  });
}