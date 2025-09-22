import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';

// Enum to represent the different payment statuses for better code readability
enum PaymentStatus { paid, unpaid, pending }

class FeesCard extends StatelessWidget {
  final String installmentName;
  final String dueDate;
  final String amount;
  final PaymentStatus status;
  final VoidCallback onTap;

  const FeesCard({
    super.key,
    required this.installmentName,
    required this.dueDate,
    required this.amount,
    required this.status,
    required this.onTap,
  });

  // Helper method to get the display properties based on status
  ({Color color, String text}) _getStatusStyle(ThemeData theme) {
    switch (status) {
      case PaymentStatus.paid:
        return (color: Colors.green, text: 'PAID');
      case PaymentStatus.pending:
        return (color: Colors.amber.shade700, text: 'PENDING');
      case PaymentStatus.unpaid:
        return (color: Colors.red, text: 'UNPAID');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final statusStyle = _getStatusStyle(theme);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: isDark
              ? theme.colorScheme.surface.withValues(alpha: 0.4)
              : Colors.white.withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.2),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.08),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      installmentName,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dueDate,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  '₹$amount',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: amount.contains('*')
                        ? Colors.orange
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color:
                      statusStyle.color.withValues(alpha: isDark ? 0.15 : 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        statusStyle.color.withValues(alpha: isDark ? 0.5 : 0.4),
                  ),
                ),
                child: Text(
                  statusStyle.text,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: statusStyle.color,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeesDetailDialog extends StatelessWidget {
  final String installmentName;
  final String dueDate;
  final String amount;
  final VoidCallback onPayNow;

  const FeesDetailDialog({
    super.key,
    required this.installmentName,
    required this.dueDate,
    required this.amount,
    required this.onPayNow,
  });

  @override
  Widget build(BuildContext context) {
    // This dialog is now only for UNPAID items.
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              installmentName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Due Date: $dueDate',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            Text(
              'Amount: ₹$amount',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog first
                  onPayNow(); // Then trigger the navigation
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Pay Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MAJOR CHANGE ---
// FeesScreen is now a StatefulWidget to manage the list state.
class FeesScreen extends StatefulWidget {
  const FeesScreen({super.key});

  @override
  State<FeesScreen> createState() => _FeesScreenState();
}

class _FeesScreenState extends State<FeesScreen> {
  // The list of fees is now state that can be modified.
  late List<Map<String, dynamic>> feesList;

  @override
  void initState() {
    super.initState();
    // Initialize with sample data. In a real app, this would come from an API.
    feesList = [
      {
        'id': 'apr2025',
        'name': 'April Installment',
        'date': '2025-04-20',
        'amount': '6140*',
        'status': PaymentStatus.unpaid,
      },
      {
        'id': 'jul2025',
        'name': 'July Installment',
        'date': '2025-07-20',
        'amount': '5230*',
        'status': PaymentStatus.unpaid,
      },
      {
        'id': 'aug2025',
        'name': 'August Installment',
        'date': '2025-08-20',
        'amount': '5000',
        'status': PaymentStatus.unpaid,
      },
      {
        'id': 'oct2025',
        'name': 'October Installment',
        'date': '2025-10-20',
        'amount': '5000',
        'status': PaymentStatus.pending, // Example of a pending item
        'transactionId': 'PENDING_ID_123',
        'paymentDate': DateTime.now().subtract(const Duration(days: 2)),
      },
      {
        'id': 'dec2025',
        'name': 'December Installment',
        'date': '2025-12-20',
        'amount': '5000',
        'status': PaymentStatus.paid, // Example of a paid item
        'transactionId': 'PAID_ID_456',
        'paymentDate': DateTime.now().subtract(const Duration(days: 5)),
      },
    ];
  }

  void _handlePayment(String feeId) async {
    final fee = feesList.firstWhere((f) => f['id'] == feeId);

    // Navigate to the payment page and wait for a result.
    final result = await Navigator.pushNamed(
      context,
      AppRouter.paymentPage,
      arguments: {
        'amount': (fee['amount'] as String).replaceAll('*', ''),
        'installmentName': fee['name'] as String,
      },
    );

    // If payment was submitted successfully, update status to pending
    if (result == true && mounted) {
      setState(() {
        final index = feesList.indexWhere((f) => f['id'] == feeId);
        if (index != -1) {
          feesList[index]['status'] = PaymentStatus.pending;
          // Generate a transaction ID for pending payment
          feesList[index]['transactionId'] =
              'PENDING_${DateTime.now().millisecondsSinceEpoch}';
          feesList[index]['paymentDate'] = DateTime.now();
        }
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Payment proof submitted! Status changed to Pending.'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void _handleCardTap(Map<String, dynamic> fee) {
    final status = fee['status'] as PaymentStatus;

    if (status == PaymentStatus.unpaid) {
      showDialog(
        context: context,
        builder: (context) => FeesDetailDialog(
          installmentName: fee['name'] as String,
          dueDate: _formatDateLong(fee['date'] as String),
          amount: fee['amount'] as String,
          onPayNow: () => _handlePayment(fee['id'] as String),
        ),
      );
    } else {
      // For PAID or PENDING, navigate directly to the details/success screen.
      Navigator.pushNamed(
        context,
        AppRouter.paymentSuccess,
        arguments: {
          'amountPaid': (fee['amount'] as String).replaceAll('*', ''),
          'paymentDate': fee['paymentDate'] ?? DateTime.now(),
          'paymentMethod': 'UPI',
          'transactionId': fee['transactionId'] ?? 'N/A',
          'status': status, // Pass the status to the success screen
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fees'),
      ),
      body: ListView.builder(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: feesList.length,
        itemBuilder: (context, index) {
          final fee = feesList[index];
          return FeesCard(
            installmentName: fee['name'] as String,
            dueDate: _formatDate(fee['date'] as String),
            amount: fee['amount'] as String,
            status: fee['status'] as PaymentStatus,
            onTap: () => _handleCardTap(fee),
          );
        },
      ),
    );
  }

  String _formatDate(String date) {
    final parts = date.split('-');
    return '${parts[0]}-${parts[1]}-${parts[2]}';
  }

  String _formatDateLong(String date) {
    final parts = date.split('-');
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    final month = months[int.parse(parts[1]) - 1];
    return '${parts[2]} $month ${parts[0]}';
  }
}
