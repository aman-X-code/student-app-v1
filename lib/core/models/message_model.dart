// lib/core/models/message_model.dart

class MessageAttachment {
  final String id;
  final String type; // 'image', 'video', 'audio', 'document'
  final String url;
  final String? thumbnail;
  final String? fileName;
  final int? fileSize; // in bytes
  final String? duration; // for audio/video
  final int? width;
  final int? height;

  const MessageAttachment({
    required this.id,
    required this.type,
    required this.url,
    this.thumbnail,
    this.fileName,
    this.fileSize,
    this.duration,
    this.width,
    this.height,
  });
}

class LinkPreview {
  final String url;
  final String title;
  final String description;
  final String? imageUrl;
  final String? siteName;

  const LinkPreview({
    required this.url,
    required this.title,
    required this.description,
    this.imageUrl,
    this.siteName,
  });
}

class Message {
  final String id;
  final String sender;
  final String message;
  final String time;
  final String date; // Added date field for date separators
  final String
      type; // 'text', 'image', 'video', 'audio', 'document', 'link', 'mixed'
  final bool isMe;
  final List<MessageAttachment> attachments;
  final LinkPreview? linkPreview;
  final String? replyToId;
  final String? replyToMessage;

  const Message({
    required this.id,
    required this.sender,
    required this.message,
    required this.time,
    required this.date, // Added date parameter
    required this.type,
    this.isMe = false,
    this.attachments = const [],
    this.linkPreview,
    this.replyToId,
    this.replyToMessage,
  });

  // Helper getters
  bool get hasAttachments => attachments.isNotEmpty;
  bool get hasImages => attachments.any((a) => a.type == 'image');
  bool get hasAudio => attachments.any((a) => a.type == 'audio');
  bool get hasVideo => attachments.any((a) => a.type == 'video');
  bool get hasDocuments => attachments.any((a) => a.type == 'document');
  bool get hasLink => linkPreview != null;
  bool get isReply => replyToId != null;

  List<MessageAttachment> get images =>
      attachments.where((a) => a.type == 'image').toList();
  List<MessageAttachment> get documents =>
      attachments.where((a) => a.type == 'document').toList();
  List<MessageAttachment> get audioFiles =>
      attachments.where((a) => a.type == 'audio').toList();
  List<MessageAttachment> get videoFiles =>
      attachments.where((a) => a.type == 'video').toList();
}
