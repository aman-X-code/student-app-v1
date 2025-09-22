// lib/presentation/screens/multimedia/chat_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_app/core/models/message_model.dart';
import '../../../core/providers/chat_detail_provider.dart';
import '../../widgets/chat_message_bubble.dart';
import '../../widgets/chat_date_separator.dart';
import 'media_viewer_screen.dart';

class ChatDetailScreen extends ConsumerStatefulWidget {
  final String groupName;
  final String avatarUrl;
  final String chatType;

  const ChatDetailScreen({
    super.key,
    required this.groupName,
    required this.avatarUrl,
    required this.chatType,
  });

  @override
  ConsumerState<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends ConsumerState<ChatDetailScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isSearching = false;

  final List<String> _searchMatchIds = [];
  int _currentMatchIndex = -1;
  final Map<String, GlobalKey> _messageKeys = {};

  bool _showScrollButton = false;
  bool _hasMessageSelected = false; // Track if any message is selected
  final Set<String> _selectedMessageIds =
      {}; // Track multiple selected messages

  // Performance optimization: Cache the reversed messages list
  List<Message>? _cachedReversedMessages;
  List<Message>? _cachedAllMessages;

  @override
  void initState() {
    super.initState();
    final allMessages = ref.read(chatDetailProvider);
    _cachedAllMessages = allMessages;
    _cachedReversedMessages = allMessages.reversed.toList();

    for (var msg in allMessages) {
      _messageKeys[msg.id] = GlobalKey();
    }
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _scrollController.removeListener(_scrollListener);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    final show =
        _scrollController.offset > MediaQuery.of(context).size.height * 0.5;
    if (show != _showScrollButton) {
      setState(() {
        _showScrollButton = show;
      });
    }
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      0.0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  void _onSearchChanged() {
    final allMessages = ref.read(chatDetailProvider);
    setState(() {
      _searchMatchIds.clear();
      _currentMatchIndex = -1;
      final query = _searchController.text.toLowerCase();
      if (query.isNotEmpty) {
        // Search in chronological order but store results for reversed display
        for (final msg in allMessages) {
          if (msg.message.toLowerCase().contains(query) ||
              msg.sender.toLowerCase().contains(query)) {
            _searchMatchIds.add(msg.id);
          }
        }
        // Don't automatically scroll to first match when typing
        if (_searchMatchIds.isNotEmpty) {
          _currentMatchIndex = 0;
          // Only scroll if user explicitly navigates with arrows
        }
      }
    });
  }

  void _scrollToCurrentMatch() {
    if (_currentMatchIndex != -1 && _searchMatchIds.isNotEmpty) {
      final messageId = _searchMatchIds[_currentMatchIndex];
      final key = _messageKeys[messageId];

      if (key?.currentContext != null) {
        // Use a more reliable scrolling method
        Scrollable.ensureVisible(
          key!.currentContext!,
          duration: const Duration(milliseconds: 400),
          alignment: 0.5,
          curve: Curves.easeInOut,
        );
      } else {
        // If key context is not available, try again after a short delay
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Future.delayed(const Duration(milliseconds: 100), () {
            final retryKey = _messageKeys[messageId];
            if (retryKey?.currentContext != null) {
              Scrollable.ensureVisible(
                retryKey!.currentContext!,
                duration: const Duration(milliseconds: 400),
                alignment: 0.5,
                curve: Curves.easeInOut,
              );
            }
          });
        });
      }
    }
  }

  void _goToNextMatch() {
    if (_searchMatchIds.isEmpty) return;
    setState(() {
      _currentMatchIndex = (_currentMatchIndex + 1) % _searchMatchIds.length;
    });
    _scrollToCurrentMatch();
  }

  void _goToPreviousMatch() {
    if (_searchMatchIds.isEmpty) return;
    setState(() {
      _currentMatchIndex = (_currentMatchIndex - 1 + _searchMatchIds.length) %
          _searchMatchIds.length;
    });
    _scrollToCurrentMatch();
  }

  void _toggleSearch() {
    setState(() {
      if (_isSearching) {
        // Exiting search mode
        _isSearching = false;
        _searchController.clear();
        _searchMatchIds.clear();
        _currentMatchIndex = -1;
      } else {
        // Entering search mode - don't change scroll position
        _isSearching = true;
      }
    });
  }

  void _showMediaViewer() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MediaViewerScreen(
          groupName: widget.groupName,
          chatType: widget.chatType,
        ),
      ),
    );
  }

  void _onMessageSelectionChanged(bool isSelected, String messageId) {
    setState(() {
      if (isSelected) {
        _selectedMessageIds.add(messageId);
        _hasMessageSelected = true;
      } else {
        _selectedMessageIds.remove(messageId);
        _hasMessageSelected = _selectedMessageIds.isNotEmpty;
      }
    });
  }

  void _copySelectedMessages() {
    if (_selectedMessageIds.isNotEmpty) {
      final messageList = _getMessageList();
      final selectedMessages = messageList
          .where((message) => _selectedMessageIds.contains(message.id))
          .take(2) // Only copy up to 2 messages
          .toList();

      if (selectedMessages.isNotEmpty) {
        final textToCopy =
            selectedMessages.map((msg) => msg.message).join('\n\n---\n\n');

        Clipboard.setData(ClipboardData(text: textToCopy));

        final messageCount = selectedMessages.length;
        final messageText = messageCount == 1 ? 'Message' : 'Messages';

        // Show WhatsApp-style floating toast instead of SnackBar
        _showFloatingToast('$messageCount $messageText copied');

        // Deselect all messages after copying
        setState(() {
          _hasMessageSelected = false;
          _selectedMessageIds.clear();
        });
      }
    }
  }

  void _showFloatingToast(String message) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).size.height *
            0.75, // Position more towards bottom of screen
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[800]?.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.copy,
                    color: Colors.grey[400],
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    // Auto-remove after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }

  // Performance optimization: Get the appropriate message list
  List<Message> _getMessageList() {
    final allMessages = ref.watch(chatDetailProvider);

    // Update cache if messages changed
    if (_cachedAllMessages != allMessages) {
      _cachedAllMessages = allMessages;
      _cachedReversedMessages = allMessages.reversed.toList();
    }

    // Always return reversed list to maintain consistent scroll behavior
    return _cachedReversedMessages!;
  }

  // Helper method to get the total count of items (messages + date separators)
  int _getItemCount(List<Message> messages) {
    if (messages.isEmpty) return 0;

    int count = messages.length;
    String? currentDate;

    for (final message in messages) {
      if (currentDate != message.date) {
        if (currentDate != null) count++; // Add separator
        currentDate = message.date;
      }
    }

    return count;
  }

  // Helper method to get item at specific index (message or date separator)
  dynamic _getItemAtIndex(List<Message> messages, int index) {
    if (messages.isEmpty) return null;

    int messageIndex = 0;
    String? currentDate;

    for (int i = 0; i < messages.length; i++) {
      final message = messages[i];

      // Check if we need to add a date separator
      if (currentDate != null && currentDate != message.date) {
        if (index == messageIndex) {
          return currentDate; // Return date separator
        }
        messageIndex++;
      }

      if (index == messageIndex) {
        return message; // Return message
      }

      currentDate = message.date;
      messageIndex++;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final messageList = _getMessageList();

    // --- CORRECTED URLS ---
    final Map<String, String> senderAvatarByName = {
      'Mrs. Smith':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
      'Dr. Johnson':
          'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=100',
      'Admin':
          'https://images.unsplash.com/photo-1562774053-701939374585?w=100',
    };

    final bool showNoResults = _isSearching &&
        _searchController.text.isNotEmpty &&
        _searchMatchIds.isEmpty;

    final chatBackgroundColor =
        isDarkMode ? const Color(0xFF000000) : const Color(0xFFAAADB0);

    return Scaffold(
      backgroundColor: chatBackgroundColor,
      appBar: AppBar(
        backgroundColor:
            theme.appBarTheme.backgroundColor ?? theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: _isSearching
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _toggleSearch,
              )
            : null,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(fontSize: 18),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        CachedNetworkImageProvider(widget.avatarUrl),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_hasMessageSelected)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${_selectedMessageIds.length} selected',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        else ...[
                          Text(widget.groupName,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600)),
                          Text('25 members',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.7))),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
        actions: _isSearching
            ? [
                if (_searchController.text.isNotEmpty &&
                    _searchMatchIds.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Center(
                      child: Text(
                        '${_currentMatchIndex + 1} of ${_searchMatchIds.length}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_up),
                  onPressed: _goToPreviousMatch,
                  tooltip: 'Previous match',
                ),
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_down),
                  onPressed: _goToNextMatch,
                  tooltip: 'Next match',
                ),
              ]
            : [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _toggleSearch,
                  tooltip: 'Search chat',
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'media') _showMediaViewer();
                    if (value == 'copy') _copySelectedMessages();
                  },
                  itemBuilder: (context) => [
                    if (_hasMessageSelected)
                      PopupMenuItem(
                        value: 'copy',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.copy, color: Colors.grey[600]),
                                const SizedBox(width: 12),
                                Text(_selectedMessageIds.length <= 2
                                    ? (_selectedMessageIds.length == 1
                                        ? 'Copy Message'
                                        : 'Copy ${_selectedMessageIds.length} Messages')
                                    : 'Copy 2 Messages'),
                              ],
                            ),
                            if (_selectedMessageIds.length > 2) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Only 2 messages can be copied at once',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey[400],
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ],
                        ),
                      )
                    else ...[
                      const PopupMenuItem(
                          value: 'media', child: Text('View Media')),
                      const PopupMenuItem(
                          value: 'info', child: Text('Group Info')),
                    ],
                  ],
                ),
              ],
      ),
      body: Stack(
        children: [
          // Simple background color without image
          Container(
            color: chatBackgroundColor,
          ),
          Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    showNoResults
                        ? Center(
                            child: Text(
                              'No messages found',
                              style: TextStyle(
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.6)),
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            physics: const ClampingScrollPhysics(),
                            reverse:
                                true, // Always reverse to maintain scroll position
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 16.0),
                            itemCount: _getItemCount(messageList),
                            // Performance optimizations
                            itemExtent:
                                null, // Let items size themselves for better layout
                            cacheExtent:
                                500.0, // Cache more items for smooth scrolling
                            addAutomaticKeepAlives:
                                false, // Better memory management
                            addRepaintBoundaries:
                                false, // We'll add them manually where needed
                            itemBuilder: (context, index) {
                              final item = _getItemAtIndex(messageList, index);

                              if (item is Message) {
                                final message = item;
                                final isCurrentMatch = _isSearching &&
                                    _searchMatchIds.isNotEmpty &&
                                    _searchMatchIds[_currentMatchIndex] ==
                                        message.id;

                                // Determine if this message should show avatar and sender name
                                bool showAvatar = true;
                                bool showSenderName = true;

                                if (index < _getItemCount(messageList) - 1) {
                                  final nextItem =
                                      _getItemAtIndex(messageList, index + 1);
                                  if (nextItem is Message) {
                                    final nextMessage = nextItem;
                                    // If next message is from same sender, don't show avatar/name for current message
                                    // Since list is reversed, "next" message is actually the previous chronological message
                                    if (nextMessage.sender == message.sender &&
                                        !message.isMe) {
                                      showAvatar = false;
                                      showSenderName = false;
                                    }
                                  }
                                }

                                return RepaintBoundary(
                                  child: ChatMessageBubble(
                                    key: _messageKeys[message.id],
                                    message: message,
                                    avatarUrl:
                                        senderAvatarByName[message.sender],
                                    searchQuery: _searchController.text,
                                    isCurrentMatch: isCurrentMatch,
                                    showAvatar: showAvatar,
                                    showSenderName: showSenderName,
                                    onSelectionChanged:
                                        _onMessageSelectionChanged,
                                    hasOtherMessagesSelected:
                                        _selectedMessageIds.isNotEmpty &&
                                            !_selectedMessageIds
                                                .contains(message.id),
                                    isSelected: _selectedMessageIds
                                        .contains(message.id),
                                  ),
                                );
                              } else if (item is String) {
                                // This is a date separator
                                return ChatDateSeparator(
                                  date: item,
                                  currentDate:
                                      '25 August 2025', // Current date for comparison
                                );
                              }

                              return const SizedBox.shrink();
                            },
                          ),
                    // Scroll to bottom button - small and positioned to the right
                    Positioned(
                      bottom: 20,
                      right: 12,
                      child: AnimatedOpacity(
                        opacity: _showScrollButton ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: _scrollToBottom,
                              child: Icon(
                                Icons.keyboard_arrow_down,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildInfoBar(theme),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBar(ThemeData theme) {
    final isDarkMode = theme.brightness == Brightness.dark;
    final defaultStyle = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
    );
    final highlightStyle = theme.textTheme.bodyMedium?.copyWith(
      color: Colors.lightBlueAccent,
      fontWeight: FontWeight.w600,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      color: isDarkMode ? Colors.black : Colors.white,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Icon(
              Icons.info_outline,
              size: 20,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: defaultStyle,
                  children: <TextSpan>[
                    const TextSpan(text: 'Only '),
                    TextSpan(text: 'teachers', style: highlightStyle),
                    const TextSpan(text: ' and '),
                    TextSpan(text: 'admins', style: highlightStyle),
                    const TextSpan(text: ' can send messages'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
