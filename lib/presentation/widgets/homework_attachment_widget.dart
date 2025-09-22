import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/providers/homework_provider.dart';
import '../../core/services/file_download_service.dart';

class HomeworkAttachmentWidget extends StatelessWidget {
  final List<HomeworkAttachment> attachments;
  final bool isCompleted;

  const HomeworkAttachmentWidget({
    super.key,
    required this.attachments,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        if (attachments.length == 1)
          _buildSingleAttachment(context, attachments.first, theme)
        else
          _buildMultipleAttachments(context, theme),
      ],
    );
  }

  Widget _buildSingleAttachment(
    BuildContext context,
    HomeworkAttachment attachment,
    ThemeData theme,
  ) {
    final fileColor = FileDownloadService.getFileColor(attachment.type);
    final fileIcon = FileDownloadService.getFileIcon(attachment.type);

    return InkWell(
      onTap:
          isCompleted ? null : () => _downloadAttachment(context, attachment),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: fileColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: fileColor.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              fileIcon,
              color: fileColor,
              size: 16,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                attachment.name,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: fileColor,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (attachment.formattedSize.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                attachment.formattedSize,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: 10,
                ),
              ),
            ],
            if (!isCompleted) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.download,
                color: fileColor,
                size: 14,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMultipleAttachments(BuildContext context, ThemeData theme) {
    return InkWell(
      onTap: isCompleted ? null : () => _showAttachmentsBottomSheet(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.attach_file,
              color: theme.colorScheme.primary,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              '${attachments.length} attachments',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (!isCompleted) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.expand_more,
                color: theme.colorScheme.primary,
                size: 14,
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _downloadAttachment(
      BuildContext context, HomeworkAttachment attachment) {
    HapticFeedback.lightImpact();
    FileDownloadService.downloadAttachment(context, attachment);
  }

  void _showAttachmentsBottomSheet(BuildContext context) {
    HapticFeedback.lightImpact();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AttachmentsBottomSheet(
        attachments: attachments,
        isCompleted: isCompleted,
      ),
    );
  }
}

class _AttachmentsBottomSheet extends StatelessWidget {
  final List<HomeworkAttachment> attachments;
  final bool isCompleted;

  const _AttachmentsBottomSheet({
    required this.attachments,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;

    return Container(
      margin: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.attach_file,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Attachments (${attachments.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  iconSize: 20,
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.all(16),
              itemCount: attachments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final attachment = attachments[index];
                final fileColor =
                    FileDownloadService.getFileColor(attachment.type);
                final fileIcon =
                    FileDownloadService.getFileIcon(attachment.type);

                return InkWell(
                  onTap: isCompleted
                      ? null
                      : () {
                          Navigator.of(context).pop();
                          FileDownloadService.downloadAttachment(
                              context, attachment);
                        },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: fileColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: fileColor.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: fileColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            fileIcon,
                            color: fileColor,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                attachment.name,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (attachment.formattedSize.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  attachment.formattedSize,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.6),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (!isCompleted)
                          Icon(
                            Icons.download,
                            color: fileColor,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
