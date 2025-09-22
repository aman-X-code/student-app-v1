import 'package:flutter/material.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/support_ticket_card.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // --- THIS IS THE FIX ---
  // The mock data now includes a full description and a conversation history for each ticket.
  final List<Map<String, dynamic>> _allTickets = [
    {
      'id': 'ACD-782',
      'subject': 'Query about exam schedule',
      'lastUpdate': '2 hours ago',
      'status': TicketStatus.ongoing,
      'description':
          'I need to know the dates for the final exams for Class X.',
      'conversation': [
        {
          'sender': 'You',
          'message':
              'Hello, I have a query about the upcoming exam schedule. Could you please provide the dates for the final exams for Class X?',
          'time': '10:30 AM'
        },
        {
          'sender': 'Support',
          'message':
              'Hi there! We have received your query. Our team is currently looking into it and will get back to you with the schedule shortly. Thank you for your patience.',
          'time': '10:32 AM'
        },
      ]
    },
    {
      'id': 'TCH-115',
      'subject': 'Login issue on web portal',
      'lastUpdate': '5 hours ago',
      'status': TicketStatus.ongoing,
      'description':
          'I am unable to log in to the student web portal. It keeps showing an "invalid credentials" error even though my password is correct.',
      'conversation': [
        {
          'sender': 'You',
          'message':
              'I can\'t log in to the web portal. My password is correct but it says "invalid credentials".',
          'time': '08:15 AM'
        },
        {
          'sender': 'Support',
          'message':
              'We are sorry for the inconvenience. Our technical team is investigating the login issue and we will update you as soon as it is resolved.',
          'time': '08:20 AM'
        },
      ]
    },
    {
      'id': 'FEE-459',
      'subject': 'Payment confirmation pending',
      'lastUpdate': '1 day ago',
      'status': TicketStatus.completed,
      'description':
          'I made a fee payment yesterday but the status is still showing as pending. Please check and confirm the payment.',
      'conversation': [
        {
          'sender': 'You',
          'message':
              'I paid my fees yesterday via UPI but the app still shows the status as pending. Can you please check?',
          'time': 'Yesterday'
        },
        {
          'sender': 'Support',
          'message':
              'Thank you for reaching out. We have verified your payment from our end and the status has been updated to "Paid". Your receipt is now available for download. This issue is now resolved.',
          'time': 'Yesterday'
        },
      ]
    },
    {
      'id': 'ACD-654',
      'subject': 'Need clarification on assignment',
      'lastUpdate': '3 days ago',
      'status': TicketStatus.completed,
      'description':
          'In the history assignment, do we need to include citations? It was not mentioned in the instructions.',
      'conversation': [
        {
          'sender': 'You',
          'message': 'For the history assignment, are citations required?',
          'time': '3 days ago'
        },
        {
          'sender': 'Support',
          'message':
              'Yes, all sources must be cited in APA format. The instructions have been updated. This issue is now resolved.',
          'time': '3 days ago'
        },
      ]
    },
    {
      'id': 'GEN-987',
      'subject': 'General feedback on new feature',
      'lastUpdate': '5 days ago',
      'status': TicketStatus.completed,
      'description':
          'The new timetable design is excellent! It\'s much easier to read.',
      'conversation': [
        {
          'sender': 'You',
          'message': 'Just wanted to say the new timetable design is great!',
          'time': '5 days ago'
        },
        {
          'sender': 'Support',
          'message':
              'Thank you for your feedback! We are glad you like the new design. This ticket is now closed.',
          'time': '5 days ago'
        },
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ongoingTickets =
        _allTickets.where((t) => t['status'] == TicketStatus.ongoing).toList();
    final completedTickets = _allTickets
        .where((t) => t['status'] == TicketStatus.completed)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Center'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          dividerColor: Colors.transparent,
          indicatorColor: theme.colorScheme.primary,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor:
              theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          tabs: const [
            Tab(text: 'Ongoing'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTicketList(ongoingTickets),
          _buildTicketList(completedTickets),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.createTicket);
        },
        icon: const Icon(Icons.add),
        label: const Text('Create New Ticket'),
      ),
    );
  }

  Widget _buildTicketList(List<Map<String, dynamic>> tickets) {
    if (tickets.isEmpty) {
      return const Center(
        child: Text(
          'No tickets found.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return SupportTicketCard(
          ticketId: ticket['id'],
          subject: ticket['subject'],
          lastUpdate: ticket['lastUpdate'],
          status: ticket['status'],
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRouter.ticketDetail,
              arguments: ticket,
            );
          },
        );
      },
    );
  }
}
