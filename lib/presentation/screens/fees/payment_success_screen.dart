import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
// REMOVED: permission_handler is no longer needed for this approach.
// import 'package:permission_handler/permission_handler.dart';

import '../../widgets/fees_card.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final String amountPaid;
  final DateTime paymentDate;
  final String paymentMethod;
  final String transactionId;
  final PaymentStatus status;

  const PaymentSuccessScreen({
    super.key,
    required this.amountPaid,
    required this.paymentDate,
    required this.paymentMethod,
    required this.transactionId,
    required this.status,
  });

  // --- THIS IS THE NEW, CORRECTED FUNCTION ---
  Future<void> _downloadReceipt(BuildContext context) async {
    try {
      // 1. Generate the PDF bytes.
      final pdfBytes = await _generatePdfBytes();

      // 2. Get the app's temporary directory, which requires no permissions.
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/receipt_$transactionId.pdf';
      final file = File(filePath);

      // 3. Save the file to the temporary directory.
      await file.writeAsBytes(pdfBytes);

      // 4. Immediately ask the user to open the file.
      // This will open their default PDF viewer, from which they can save or share it.
      final result = await OpenFile.open(filePath);

      if (result.type != ResultType.done && context.mounted) {
        // If opening the file failed, show an error message.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Could not open the receipt: ${result.message}')),
        );
      }
    } catch (e) {
      // Handle any other errors during the process.
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create receipt: $e')),
        );
      }
    }
  }

  // This function now just generates the PDF data
  Future<List<int>> _generatePdfBytes() async {
    final pdf = pw.Document();
    final logo = pw.MemoryImage(
      (await rootBundle.load('assets/images/school_logo.png'))
          .buffer
          .asUint8List(),
    );

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Payment Receipt',
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold, fontSize: 24)),
                  pw.Image(logo, width: 50, height: 50),
                ],
              ),
              pw.Divider(height: 30),
              pw.SizedBox(height: 20),
              _buildPdfDetailRow('Amount Paid:', 'Rs. $amountPaid'),
              _buildPdfDetailRow('Payment Status:', 'Successful'),
              _buildPdfDetailRow('Payment Date:',
                  DateFormat('yyyy-MM-dd hh:mm a').format(paymentDate)),
              _buildPdfDetailRow('Payment Method:', paymentMethod),
              _buildPdfDetailRow('Transaction ID:', transactionId),
              pw.SizedBox(height: 50),
              pw.Divider(),
              pw.SizedBox(height: 20),
              pw.Center(
                child: pw.Text('Thank you for your payment!',
                    style: const pw.TextStyle(fontSize: 14)),
              ),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.Text(
                    'This is a computer-generated receipt and does not require a signature.',
                    style: pw.TextStyle(
                        fontStyle: pw.FontStyle.italic, color: PdfColors.grey)),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  pw.Widget _buildPdfDetailRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8.0),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final isSuccessful = status == PaymentStatus.paid;

    final iconData = isSuccessful
        ? Icons.check_circle_outline_rounded
        : Icons.hourglass_top_rounded;
    final iconColor = isSuccessful ? Colors.green : Colors.amber.shade700;
    final titleText =
        isSuccessful ? 'Payment Successful!' : 'Payment Submitted!';
    final subtitleText = isSuccessful
        ? 'Your payment has been successfully processed.'
        : 'Your payment is awaiting confirmation from the school.';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Payment Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Icon(iconData, size: 80, color: iconColor),
              const SizedBox(height: 12),
              Text(
                titleText,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                subtitleText,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 20),
              _buildDetailsCard(context, isDarkMode),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isSuccessful) ...[
                    ElevatedButton.icon(
                      onPressed: () => _downloadReceipt(context),
                      icon: const Icon(Icons.download_rounded),
                      label: const Text('DOWNLOAD RECEIPT'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor:
                            theme.colorScheme.primary.withValues(alpha: 0.15),
                        foregroundColor: theme.colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('DONE'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context, bool isDarkMode) {
    final isSuccessful = status == PaymentStatus.paid;
    final statusText = isSuccessful ? 'Successful' : 'Pending Approval';
    final statusColor = isSuccessful ? Colors.green : Colors.amber.shade700;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: (isDarkMode ? Colors.black : Colors.grey)
                .withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDetailRow(context, 'Amount Paid', '₹$amountPaid'),
          Divider(
              color: isDarkMode ? Colors.grey[700] : Colors.grey[200],
              height: 8),
          _buildDetailRow(
            context,
            'Payment Status',
            statusText,
            valueColor: statusColor,
            isStatus: true,
          ),
          Divider(
              color: isDarkMode ? Colors.grey[700] : Colors.grey[200],
              height: 8),
          _buildDetailRow(
            context,
            'Payment Date',
            DateFormat('yyyy-MM-dd hh:mm a').format(paymentDate),
          ),
          Divider(
              color: isDarkMode ? Colors.grey[700] : Colors.grey[200],
              height: 8),
          _buildDetailRow(context, 'Payment Method', paymentMethod),
          Divider(
              color: isDarkMode ? Colors.grey[700] : Colors.grey[200],
              height: 8),
          _buildDetailRow(context, 'Transaction ID', transactionId),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String title,
    String value, {
    Color? valueColor,
    bool isStatus = false,
  }) {
    final theme = Theme.of(context);
    final statusIcon = status == PaymentStatus.paid
        ? Icons.check_circle_rounded
        : Icons.info_outline_rounded;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              if (isStatus)
                Icon(
                  statusIcon,
                  color: valueColor ?? theme.colorScheme.onSurface,
                  size: 16,
                ),
              if (isStatus) const SizedBox(width: 6),
              Text(
                value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: valueColor ?? theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
