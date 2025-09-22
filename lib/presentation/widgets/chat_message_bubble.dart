// lib/presentation/widgets/chat_message_bubble.dart

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:student_app/core/models/message_model.dart';

class ChatMessageBubble extends StatefulWidget {
  final Message message;
  final String? avatarUrl;
  final String searchQuery;
  final bool isCurrentMatch;
  final bool showAvatar;
  final bool showSenderName;
  final Function(bool, String)? onSelectionChanged;
  final bool hasOtherMessagesSelected; // New parameter
  final bool isSelected; // New parameter to track external selection state

  const ChatMessageBubble({
    super.key,
    required this.message,
    this.avatarUrl,
    this.searchQuery = '',
    this.isCurrentMatch = false,
    this.showAvatar = true,
    this.showSenderName = true,
    this.onSelectionChanged,
    this.hasOtherMessagesSelected = false, // New parameter
    this.isSelected = false, // New parameter
  });

  @override
  State<ChatMessageBubble> createState() => _ChatMessageBubbleState();
}

class _ChatMessageBubbleState extends State<ChatMessageBubble> {
  bool _isPlaying = false;
  double _playbackSpeed = 1.0;
  final double _progress = 0.3; // Simulated progress
  bool _isLongPressed = false; // Track long press state
  Timer? _longPressTimer; // Timer for custom long press duration

  // Random colors for sender names to avoid confusion
  static const List<Color> _senderColors = [
    Color(0xFF00BCD4), // Cyan
    Color(0xFF4CAF50), // Green
    Color(0xFFFF9800), // Orange
    Color(0xFF9C27B0), // Purple
    Color(0xFFE91E63), // Pink
    Color(0xFF3F51B5), // Indigo
    Color(0xFF009688), // Teal
    Color(0xFFFF5722), // Deep Orange
    Color(0xFF795548), // Brown
    Color(0xFF607D8B), // Blue Grey
  ];

  Color _getSenderColor(String senderName) {
    final hash = senderName.hashCode;
    return _senderColors[hash.abs() % _senderColors.length];
  }

  @override
  void didUpdateWidget(ChatMessageBubble oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If external selection state changes, update local state accordingly
    if (oldWidget.isSelected != widget.isSelected) {
      if (!widget.isSelected && _isLongPressed) {
        // External deselection occurred, clear local state
        setState(() {
          _isLongPressed = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _longPressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    // New dark bubble design colors
    final bubbleColor = widget.message.isMe
        ? (isDarkMode ? const Color(0xFF005C4B) : const Color(0xFFE7FFDB))
        : (isDarkMode
            ? const Color(0xFF15181B)
            : const Color(
                0xFFEFF6FF)); // Dark for dark mode, light blue for light mode

    final textColor = widget.message.isMe
        ? Colors.white
        : (isDarkMode
            ? Colors.white
            : Colors.black); // White for dark mode, black for light mode

    // Use external selection state if available, otherwise use local state
    final isCurrentlySelected = widget.isSelected || _isLongPressed;

    return RepaintBoundary(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisAlignment: widget.message.isMe
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!widget.message.isMe && widget.showAvatar) ...[
              RepaintBoundary(
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: widget.avatarUrl != null
                      ? CachedNetworkImageProvider(widget.avatarUrl!)
                      : null,
                  child: widget.avatarUrl == null
                      ? const Icon(Icons.person, size: 18, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 8),
            ],
            if (!widget.message.isMe && !widget.showAvatar) ...[
              const SizedBox(width: 40), // Space for hidden avatar
            ],
            Flexible(
              child: GestureDetector(
                onLongPressStart: (_) {
                  // Start a timer for custom long press duration (shorter than default)
                  _longPressTimer =
                      Timer(const Duration(milliseconds: 300), () {
                    if (mounted) {
                      setState(() => _isLongPressed = !_isLongPressed);
                      widget.onSelectionChanged
                          ?.call(_isLongPressed, widget.message.id);
                    }
                  });
                },
                onLongPressEnd: (_) {
                  // Cancel timer if long press ends before completion
                  _longPressTimer?.cancel();
                },
                onLongPressCancel: () {
                  // Cancel timer if long press is cancelled
                  _longPressTimer?.cancel();
                },
                onTap: () {
                  if (_isLongPressed) {
                    // Deselect this message
                    setState(() => _isLongPressed = false);
                    widget.onSelectionChanged?.call(false, widget.message.id);
                  } else if (widget.hasOtherMessagesSelected) {
                    // If other messages are selected, single tap selects this one
                    setState(() => _isLongPressed = true);
                    widget.onSelectionChanged?.call(true, widget.message.id);
                  }
                },
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: screenWidth * 0.75,
                    minHeight: 40, // Ensure minimum height to prevent clipping
                  ),
                  decoration: BoxDecoration(
                    color: isCurrentlySelected
                        ? const Color(
                            0xFF4C4C4C) // Solid selection color when selected
                        : bubbleColor, // Original bubble color when not selected
                    borderRadius: BorderRadius.only(
                      topLeft: widget.message.isMe
                          ? const Radius.circular(16)
                          : const Radius.circular(0),
                      topRight: const Radius.circular(16),
                      bottomLeft: const Radius.circular(16),
                      bottomRight: widget.message.isMe
                          ? const Radius.circular(0)
                          : const Radius.circular(16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Reply indicator
                      if (widget.message.isReply)
                        _buildReplyIndicator(theme, textColor),

                      // Sender name for group messages (yellow text at top-left)
                      if (!widget.message.isMe && widget.showSenderName)
                        _buildSenderName(theme),

                      // Main message content
                      _buildMessageContent(context, theme, textColor),

                      // Time stamp (white text at bottom-right)
                      _buildTimeStamp(theme, textColor),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyIndicator(ThemeData theme, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(left: 8, right: 8, top: 6),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border(
          left: BorderSide(
            color: theme.colorScheme.primary,
            width: 3,
          ),
        ),
      ),
      child: Text(
        widget.message.replyToMessage ?? '',
        style: theme.textTheme.bodySmall?.copyWith(
          color: textColor.withValues(alpha: 0.7),
          fontStyle: FontStyle.italic,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildSenderName(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 2),
      child: Text(
        widget.message.sender,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: _getSenderColor(
              widget.message.sender), // Different colors for different senders
        ),
      ),
    );
  }

  Widget _buildMessageContent(
      BuildContext context, ThemeData theme, Color textColor) {
    switch (widget.message.type) {
      case 'image':
        return _buildImageContent(context, theme, textColor);
      case 'video':
        return _buildVideoContent(context, theme, textColor);
      case 'audio':
        return _buildAudioContent(context, theme, textColor);
      case 'document':
        return _buildDocumentContent(context, theme, textColor);
      case 'link':
        return _buildLinkContent(context, theme, textColor);
      case 'mixed':
        return _buildMixedContent(context, theme, textColor);
      default:
        return _buildTextContent(theme, textColor);
    }
  }

  Widget _buildImageContent(
      BuildContext context, ThemeData theme, Color textColor) {
    final images = widget.message.images;
    if (images.isEmpty) {
      return _buildTextContent(theme, textColor);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 4),
          child: _buildImageGrid(context, images),
        ),
        if (widget.message.message.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child:
                _buildHighlightedText(widget.message.message, textColor, theme),
          ),
        ],
      ],
    );
  }

  Widget _buildImageGrid(BuildContext context, List<MessageAttachment> images) {
    if (images.length == 1) {
      return _buildSingleImage(context, images.first, images);
    } else if (images.length == 2) {
      return _buildTwoImages(context, images);
    } else if (images.length == 4) {
      return _buildFourImagesGrid(context, images); // New 2x2 grid for 4 images
    } else {
      return _buildMultipleImages(context, images);
    }
  }

  Widget _buildSingleImage(BuildContext context, MessageAttachment image,
      List<MessageAttachment> allImages) {
    return GestureDetector(
      onTap: () => _openImageGallery(context, allImages, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl: image.url,
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            height: 200,
            color: Colors.grey.shade300,
            child: const Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (context, url, error) => Container(
            height: 200,
            color: Colors.grey.shade300,
            child: const Icon(Icons.error),
          ),
        ),
      ),
    );
  }

  Widget _buildTwoImages(BuildContext context, List<MessageAttachment> images) {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _openImageGallery(context, images, 0),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
                child: CachedNetworkImage(
                  imageUrl: images[0].url,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4), // 4px spacing between images
          Expanded(
            child: GestureDetector(
              onTap: () => _openImageGallery(context, images, 1),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12), // All edges rounded
                child: CachedNetworkImage(
                  imageUrl: images[1].url,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // New method for 2x2 grid layout as shown in the image
  Widget _buildFourImagesGrid(
      BuildContext context, List<MessageAttachment> images) {
    return SizedBox(
      height: 200,
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 0),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: CachedNetworkImage(
                        imageUrl: images[0].url,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4), // 4px spacing between images
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 1),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: CachedNetworkImage(
                        imageUrl: images[1].url,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4), // 4px spacing between rows
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 2),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: CachedNetworkImage(
                        imageUrl: images[2].url,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4), // 4px spacing between images
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 3),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: CachedNetworkImage(
                        imageUrl: images[3].url,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMultipleImages(
      BuildContext context, List<MessageAttachment> images) {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _openImageGallery(context, images, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12), // All edges rounded
                child: CachedNetworkImage(
                  imageUrl: images[0].url,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4), // 4px spacing between images
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 1),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: CachedNetworkImage(
                        imageUrl: images[1].url,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4), // 4px spacing between rows
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openImageGallery(context, images, 2),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12), // All edges rounded
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            imageUrl: images[2].url,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          if (images.length > 3)
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(
                                    12), // All edges rounded
                              ),
                              child: Center(
                                child: Text(
                                  '+${images.length - 3}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoContent(
      BuildContext context, ThemeData theme, Color textColor) {
    final video = widget.message.videoFiles.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 4),
          child: GestureDetector(
            onTap: () => _openVideoPlayer(context, video),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CachedNetworkImage(
                    imageUrl: video.thumbnail ?? '',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow,
                        color: Colors.white, size: 32),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        video.duration ?? '',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (widget.message.message.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
            child:
                _buildHighlightedText(widget.message.message, textColor, theme),
          ),
        ],
      ],
    );
  }

  Widget _buildAudioContent(
      BuildContext context, ThemeData theme, Color textColor) {
    final audio = widget.message.audioFiles.first;
    final isDarkMode = theme.brightness == Brightness.dark;
    final audioColor = isDarkMode ? Colors.white70 : Colors.grey.shade700;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isPlaying = !_isPlaying;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: audioColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: audioColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // WhatsApp-style audio waveform dots
                Expanded(
                  child: _buildAudioWaveform(audioColor),
                ),
                const SizedBox(width: 8),
                // Duration text
                Text(
                  audio.duration ?? '0:00',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: textColor.withValues(alpha: 0.7),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 8),
                // Speed control
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (_playbackSpeed == 1.0) {
                        _playbackSpeed = 1.5;
                      } else if (_playbackSpeed == 1.5) {
                        _playbackSpeed = 2.0;
                      } else {
                        _playbackSpeed = 1.0;
                      }
                    });
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: audioColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${_playbackSpeed}x',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: audioColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioWaveform(Color audioColor) {
    // Create WhatsApp-style audio waveform with dots
    const int dotCount = 30;
    final List<double> waveformHeights = [
      2,
      4,
      3,
      5,
      2,
      6,
      4,
      3,
      7,
      2,
      5,
      3,
      4,
      6,
      2,
      3,
      5,
      4,
      2,
      6,
      3,
      4,
      5,
      2,
      7,
      3,
      4,
      2,
      5,
      3
    ];

    return SizedBox(
      height: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(dotCount, (index) {
          final isPlayed = index < (dotCount * _progress).round();
          return Container(
            width: 2,
            height: waveformHeights[index % waveformHeights.length],
            decoration: BoxDecoration(
              color: isPlayed ? audioColor : audioColor.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(1),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDocumentContent(
      BuildContext context, ThemeData theme, Color textColor) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...widget.message.documents.map((doc) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: _getDocumentColor(doc.fileName ?? '')
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        _getDocumentIcon(doc.fileName ?? ''),
                        color: _getDocumentColor(doc.fileName ?? ''),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doc.fileName ?? 'Document',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          if (doc.fileSize != null)
                            Text(
                              _formatFileSize(doc.fileSize!),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: textColor.withValues(alpha: 0.7),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
          if (widget.message.message.isNotEmpty)
            _buildHighlightedText(widget.message.message, textColor, theme),
        ],
      ),
    );
  }

  Widget _buildLinkContent(
      BuildContext context, ThemeData theme, Color textColor) {
    final link = widget.message.linkPreview!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.message.message.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
            child:
                _buildHighlightedText(widget.message.message, textColor, theme),
          ),
        ],
        Container(
          margin: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (link.imageUrl != null)
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(6)),
                  child: CachedNetworkImage(
                    imageUrl: link.imageUrl!,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(
                    12), // Increased padding to prevent text clipping
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (link.siteName != null)
                      Text(
                        _getDisplaySiteName(link.siteName!),
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _getSiteColor(link.siteName!),
                        ),
                      ),
                    const SizedBox(height: 4), // Increased spacing
                    Text(
                      link.title,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4), // Increased spacing
                    Text(
                      link.description,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: textColor.withValues(alpha: 0.7),
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMixedContent(
      BuildContext context, ThemeData theme, Color textColor) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.message.message.isNotEmpty) ...[
            _buildHighlightedText(widget.message.message, textColor, theme),
            const SizedBox(height: 8),
          ],
          ...widget.message.attachments.map((attachment) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: _buildAttachmentItem(attachment, theme, textColor),
              )),
        ],
      ),
    );
  }

  Widget _buildAttachmentItem(
      MessageAttachment attachment, ThemeData theme, Color textColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _getDocumentColor(attachment.fileName ?? '')
                .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getDocumentIcon(attachment.fileName ?? ''),
            color: _getDocumentColor(attachment.fileName ?? ''),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attachment.fileName ?? 'File',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              if (attachment.fileSize != null)
                Text(
                  _formatFileSize(attachment.fileSize!),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: textColor.withValues(alpha: 0.6),
                    fontSize: 11,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextContent(ThemeData theme, Color textColor) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(8, 6, 8, 4), // Increased bottom padding
      child: _buildHighlightedText(widget.message.message, textColor, theme),
    );
  }

  Widget _buildTimeStamp(ThemeData theme, Color textColor) {
    final isDarkMode = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          8, 2, 8, 6), // Increased bottom padding to prevent clipping
      child: Align(
        alignment: Alignment.bottomRight,
        child: Text(
          widget.message.time,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDarkMode
                ? Colors.white
                : Colors.black, // White for dark mode, black for light mode
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String text, Color textColor, ThemeData theme) {
    final isDarkMode = theme.brightness == Brightness.dark;
    final enhancedTextColor = widget.message.isMe
        ? Colors.white
        : (isDarkMode
            ? Colors.white
            : Colors.black); // White for dark mode, black for light mode

    if (widget.searchQuery.isEmpty) {
      return Text(
        text,
        style: TextStyle(
          fontFamily: 'Inter',
          color: enhancedTextColor,
          fontSize: 16,
          fontWeight: FontWeight.w400, // Normal weight
        ),
      );
    }

    final normalStyle = TextStyle(
      fontFamily: 'Inter',
      color: enhancedTextColor,
      fontSize: 16,
      fontWeight: FontWeight.w400, // Normal weight
    );
    final highlightStyle = normalStyle.copyWith(
      backgroundColor: Colors.yellow.withValues(alpha: 0.5),
    );
    final currentMatchHighlightStyle = normalStyle.copyWith(
      backgroundColor: Colors.orangeAccent,
      fontWeight: FontWeight.bold,
    );

    final spans = <TextSpan>[];
    int start = 0;
    final query = widget.searchQuery.toLowerCase();
    final textLower = text.toLowerCase();

    while (start < text.length) {
      final indexOfHighlight = textLower.indexOf(query, start);
      if (indexOfHighlight == -1) {
        spans.add(TextSpan(text: text.substring(start), style: normalStyle));
        break;
      } else {
        if (indexOfHighlight > start) {
          spans.add(TextSpan(
            text: text.substring(start, indexOfHighlight),
            style: normalStyle,
          ));
        }
        final end = indexOfHighlight + query.length;
        spans.add(TextSpan(
          text: text.substring(indexOfHighlight, end),
          style: widget.isCurrentMatch
              ? currentMatchHighlightStyle
              : highlightStyle,
        ));
        start = end;
      }
    }

    return RichText(text: TextSpan(children: spans));
  }

  void _openImageGallery(
      BuildContext context, List<MessageAttachment> images, int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => _ImageGalleryScreen(
          images: images,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  void _openVideoPlayer(BuildContext context, MessageAttachment video) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => _VideoPlayerScreen(video: video),
      ),
    );
  }

  IconData _getDocumentIcon(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    switch (extension) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'xls':
      case 'xlsx':
        return Icons.table_chart;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow;
      default:
        return Icons.insert_drive_file;
    }
  }

  Color _getDocumentColor(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    switch (extension) {
      case 'pdf':
        return Colors.red;
      case 'doc':
      case 'docx':
        return Colors.blue;
      case 'xls':
      case 'xlsx':
        return Colors.green;
      case 'ppt':
      case 'pptx':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '${bytes}B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)}KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
  }

  String _getDisplaySiteName(String siteName) {
    final lowerSiteName = siteName.toLowerCase();
    if (lowerSiteName.contains('youtube')) {
      return 'YouTube';
    }
    if (lowerSiteName.contains('github')) {
      return 'GitHub';
    }
    if (lowerSiteName.contains('national geographic') ||
        lowerSiteName.contains('natgeo')) {
      return 'National Geographic';
    }
    if (lowerSiteName.contains('twitter')) {
      return 'Twitter';
    }
    if (lowerSiteName.contains('facebook')) {
      return 'Facebook';
    }
    if (lowerSiteName.contains('instagram')) {
      return 'Instagram';
    }
    if (lowerSiteName.contains('linkedin')) {
      return 'LinkedIn';
    }
    if (lowerSiteName.contains('medium')) {
      return 'Medium';
    }
    if (lowerSiteName.contains('stackoverflow')) {
      return 'Stack Overflow';
    }
    return siteName;
  }

  Color _getSiteColor(String siteName) {
    final lowerSiteName = siteName.toLowerCase();
    if (lowerSiteName.contains('youtube')) {
      return const Color(0xFFFF0000); // YouTube red
    }
    if (lowerSiteName.contains('github')) {
      return const Color(0xFF333333); // GitHub dark
    }
    if (lowerSiteName.contains('national geographic') ||
        lowerSiteName.contains('natgeo')) {
      return const Color(0xFF00A651); // NatGeo green
    }
    if (lowerSiteName.contains('twitter')) {
      return const Color(0xFF1DA1F2); // Twitter blue
    }
    if (lowerSiteName.contains('facebook')) {
      return const Color(0xFF1877F2); // Facebook blue
    }
    if (lowerSiteName.contains('instagram')) {
      return const Color(0xFFE4405F); // Instagram pink
    }
    if (lowerSiteName.contains('linkedin')) {
      return const Color(0xFF0A66C2); // LinkedIn blue
    }
    if (lowerSiteName.contains('medium')) {
      return const Color(0xFF00AB6C); // Medium green
    }
    if (lowerSiteName.contains('stackoverflow')) {
      return const Color(0xFFF48024); // Stack Overflow orange
    }
    return const Color(0xFF2196F3); // Default blue
  }
}

// Image Gallery Screen
class _ImageGalleryScreen extends StatefulWidget {
  final List<MessageAttachment> images;
  final int initialIndex;

  const _ImageGalleryScreen({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_ImageGalleryScreen> createState() => _ImageGalleryScreenState();
}

class _ImageGalleryScreenState extends State<_ImageGalleryScreen> {
  late int currentIndex;
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '${currentIndex + 1} of ${widget.images.length}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: PageView.builder(
        controller: pageController,
        itemCount: widget.images.length,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return InteractiveViewer(
            child: Center(
              child: CachedNetworkImage(
                imageUrl: widget.images[index].url,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
                errorWidget: (context, url, error) => const Center(
                  child: Icon(Icons.error, color: Colors.white, size: 64),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Video Player Screen
class _VideoPlayerScreen extends StatelessWidget {
  final MessageAttachment video;

  const _VideoPlayerScreen({required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title:
            const Text('Video Player', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            CachedNetworkImage(
              imageUrl: video.thumbnail ?? '',
              fit: BoxFit.contain,
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child:
                  const Icon(Icons.play_arrow, color: Colors.white, size: 64),
            ),
            Positioned(
              bottom: 20,
              child: Text(
                'Video Player - ${video.duration}',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
