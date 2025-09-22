import 'package:flutter/material.dart';
import '../../widgets/notification_item.dart';

// Data model for notifications
class NotificationData {
  final String category;
  final String title;
  final String subtitle;
  final String tagText;
  final Color tagColor;
  final bool isRead;

  NotificationData({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.tagText,
    required this.tagColor,
    required this.isRead,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Mock data for notifications
  final List<NotificationData> _todayNotifications = [
    NotificationData(
        category: 'HOLIDAY',
        title: 'Diwali \'24',
        subtitle: 'Tap to explore more',
        tagText: 'NEW NOTICE',
        tagColor: Colors.blue,
        isRead: false),
    NotificationData(
        category: 'MATHS',
        title: 'Ch. 2 | Exercises...',
        subtitle: 'Tap to explore more',
        tagText: 'NEW HOMEWORK',
        tagColor: Colors.orange,
        isRead: false),
    NotificationData(
        category: 'PAY FEES',
        title: '5 days left',
        subtitle: 'Tap to pay',
        tagText: 'PENDING DUES',
        tagColor: Colors.red,
        isRead: false),
    NotificationData(
        category: 'PAY FEES',
        title: 'Last day left',
        subtitle: 'Tap to pay',
        tagText: 'PENDING DUES',
        tagColor: Colors.red,
        isRead: false),
    NotificationData(
        category: 'PAY FEES',
        title: 'Your dues are pending',
        subtitle: 'Tap to pay',
        tagText: 'PENDING DUES',
        tagColor: Colors.red,
        isRead: false),
    NotificationData(
        category: '1st Installment',
        title: '01 Apr - 31 May',
        subtitle: 'Tap to get receipt',
        tagText: 'FEES PAID',
        tagColor: Colors.green,
        isRead: false),
  ];

  final List<NotificationData> _yesterdayNotifications = [
    NotificationData(
        category: 'HOLIDAY',
        title: 'Diwali \'24',
        subtitle: 'Tap to explore more',
        tagText: 'NEW NOTICE',
        tagColor: Colors.blue,
        isRead: true),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        children: [
          _buildSectionHeader('Today', context),
          const SizedBox(height: 16),
          ..._todayNotifications.map((notification) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: NotificationItem(
                  category: notification.category,
                  title: notification.title,
                  subtitle: notification.subtitle,
                  tagText: notification.tagText,
                  tagColor: notification.tagColor,
                  isRead: notification.isRead,
                ),
              )),
          const SizedBox(height: 24),
          _buildSectionHeader('Yesterday', context),
          const SizedBox(height: 16),
          ..._yesterdayNotifications.map((notification) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: NotificationItem(
                  category: notification.category,
                  title: notification.title,
                  subtitle: notification.subtitle,
                  tagText: notification.tagText,
                  tagColor: notification.tagColor,
                  isRead: notification.isRead,
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color:
                Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
            fontWeight: FontWeight.bold,
          ),
    );
  }
}
