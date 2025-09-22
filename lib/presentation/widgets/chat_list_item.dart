import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ChatListItem extends StatelessWidget {
  final String groupName;
  final String lastMessage;
  final String sender;
  final String time;
  final int unreadCount;
  final bool isGroup;
  final String avatarUrl;
  final String chatType;
  final VoidCallback onTap;

  const ChatListItem({
    super.key,
    required this.groupName,
    required this.lastMessage,
    required this.sender,
    required this.time,
    required this.unreadCount,
    required this.isGroup,
    required this.avatarUrl,
    required this.chatType,
    required this.onTap,
  });

  IconData _getChatTypeIcon() {
    switch (chatType) {
      case 'class':
        return Icons.class_;
      case 'subject':
        return Icons.book;
      case 'school':
        return Icons.school;
      default:
        return Icons.group;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasUnread = unreadCount > 0;

    return RepaintBoundary(
      child: InkWell(
        onTap: onTap,
        highlightColor: theme.colorScheme.onSurface.withValues(alpha: 0.1),
        splashColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              RepaintBoundary(
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: avatarUrl.isNotEmpty
                      ? CachedNetworkImageProvider(avatarUrl)
                      : null,
                  onBackgroundImageError: (exception, stackTrace) {},
                  child: avatarUrl.isEmpty
                      ? Icon(
                          _getChatTypeIcon(),
                          color: Colors.grey.shade600,
                          size: 22,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            groupName,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: 16.5, // WhatsApp group name size
                              fontWeight: FontWeight
                                  .w600, // Consistent bold weight for all groups
                              color: theme.colorScheme.onSurface,
                              letterSpacing:
                                  -0.1, // Tighter letter spacing like WhatsApp
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          time,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 12, // WhatsApp time size
                            color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.6), // Consistent time color
                            fontWeight: FontWeight.normal, // Consistent weight
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lastMessage,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 14, // WhatsApp message text size
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.85),
                              fontWeight: FontWeight
                                  .normal, // Consistent weight for all messages
                              letterSpacing: -0.05, // Subtle letter spacing
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (hasUnread) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              unreadCount.toString(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
