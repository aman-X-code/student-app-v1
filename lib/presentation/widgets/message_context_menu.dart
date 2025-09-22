import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MessageContextMenu extends StatelessWidget {
  final String messageText;
  final String sender;
  final String time;
  final VoidCallback? onCopy;
  final VoidCallback? onReply;
  final VoidCallback? onForward;
  final VoidCallback? onDelete;
  final bool isMyMessage;

  const MessageContextMenu({
    super.key,
    required this.messageText,
    required this.sender,
    required this.time,
    this.onCopy,
    this.onReply,
    this.onForward,
    this.onDelete,
    this.isMyMessage = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Message preview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sender,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  messageText,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDarkMode
                        ? Colors.grey.shade300
                        : Colors.grey.shade700,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDarkMode
                        ? Colors.grey.shade500
                        : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Container(
            height: 1,
            color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade300,
          ),

          // Menu options
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                // Copy option
                _buildMenuItem(
                  context: context,
                  icon: Icons.copy,
                  label: 'Copy',
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: messageText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Message copied to clipboard'),
                        backgroundColor: theme.colorScheme.primary,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                    if (onCopy != null) onCopy!();
                  },
                  isDarkMode: isDarkMode,
                ),

                // Reply option
                if (onReply != null)
                  _buildMenuItem(
                    context: context,
                    icon: Icons.reply,
                    label: 'Reply',
                    onTap: onReply!,
                    isDarkMode: isDarkMode,
                  ),

                // Forward option
                if (onForward != null)
                  _buildMenuItem(
                    context: context,
                    icon: Icons.forward,
                    label: 'Forward',
                    onTap: onForward!,
                    isDarkMode: isDarkMode,
                  ),

                // Delete option (only for user's own messages)
                if (isMyMessage && onDelete != null)
                  _buildMenuItem(
                    context: context,
                    icon: Icons.delete_outline,
                    label: 'Delete',
                    onTap: onDelete!,
                    isDarkMode: isDarkMode,
                    isDestructive: true,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDarkMode,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isDestructive
                  ? Colors.red.shade400
                  : (isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isDestructive
                    ? Colors.red.shade400
                    : (isDarkMode
                        ? Colors.grey.shade300
                        : Colors.grey.shade700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
