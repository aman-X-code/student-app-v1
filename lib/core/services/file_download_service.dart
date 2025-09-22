import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../providers/homework_provider.dart';

class FileDownloadService {
  static Future<void> downloadAttachment(
    BuildContext context,
    HomeworkAttachment attachment,
  ) async {
    // Store the navigator for proper dialog management
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      // Show loading indicator
      _showDownloadDialog(context, attachment.name);

      // Simulate download delay (replace with actual download logic)
      await Future.delayed(const Duration(seconds: 2));

      // Close loading dialog
      navigator.pop();

      // Small delay to ensure dialog is closed before showing snackbar
      await Future.delayed(const Duration(milliseconds: 100));

      // Show success message
      _showSuccessSnackBar(scaffoldMessenger, attachment.name);

      // In a real app, you would:
      // 1. Use packages like dio for HTTP requests
      // 2. Use path_provider to get the downloads directory
      // 3. Save the file to device storage
      // 4. Open the file with appropriate app
    } catch (e) {
      // Close loading dialog if still open
      try {
        navigator.pop();
      } catch (_) {
        // Dialog might already be closed
      }

      // Small delay before showing error
      await Future.delayed(const Duration(milliseconds: 100));

      // Show error message
      _showErrorSnackBar(
          scaffoldMessenger, 'Failed to download ${attachment.name}');
    }
  }

  static void _showDownloadDialog(BuildContext context, String fileName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Downloading $fileName...',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _showSuccessSnackBar(
      ScaffoldMessengerState scaffoldMessenger, String fileName) {
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.download_done, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text('$fileName downloaded successfully')),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Open',
          textColor: Colors.white,
          onPressed: () {
            // Open file logic here
            HapticFeedback.lightImpact();
          },
        ),
      ),
    );
  }

  static void _showErrorSnackBar(
      ScaffoldMessengerState scaffoldMessenger, String message) {
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static IconData getFileIcon(String fileType) {
    switch (fileType.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'image':
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return Icons.image;
      case 'video':
      case 'mp4':
      case 'avi':
      case 'mov':
        return Icons.video_file;
      case 'audio':
      case 'mp3':
      case 'wav':
        return Icons.audio_file;
      case 'zip':
      case 'rar':
        return Icons.folder_zip;
      case 'txt':
        return Icons.text_snippet;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow;
      case 'xls':
      case 'xlsx':
        return Icons.table_chart;
      default:
        return Icons.attach_file;
    }
  }

  static Color getFileColor(String fileType) {
    switch (fileType.toLowerCase()) {
      case 'pdf':
        return const Color(0xFFE53E3E);
      case 'doc':
      case 'docx':
        return const Color(0xFF2B6CB0);
      case 'image':
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return const Color(0xFF38A169);
      case 'video':
      case 'mp4':
      case 'avi':
      case 'mov':
        return const Color(0xFF9F7AEA);
      case 'audio':
      case 'mp3':
      case 'wav':
        return const Color(0xFFED8936);
      case 'zip':
      case 'rar':
        return const Color(0xFF718096);
      case 'txt':
        return const Color(0xFF4A5568);
      case 'ppt':
      case 'pptx':
        return const Color(0xFFD69E2E);
      case 'xls':
      case 'xlsx':
        return const Color(0xFF38A169);
      default:
        return const Color(0xFF718096);
    }
  }
}
