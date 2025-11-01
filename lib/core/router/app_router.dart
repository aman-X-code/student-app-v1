import 'package:flutter/material.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/account_selection_screen.dart';
import '../../presentation/screens/auth/success_screen.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/explore/explore_screen.dart';
import '../../presentation/screens/multimedia/multimedia_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/fees/payment_success_screen.dart';
import '../../presentation/screens/fees/payment_page.dart';
import '../../presentation/widgets/fees_card.dart';
import '../../presentation/widgets/exams_results_card.dart';
import '../../presentation/screens/support/support_screen.dart';
import '../../presentation/screens/support/create_ticket_screen.dart';
import '../../presentation/screens/notices/notice_board_screen.dart';
import '../../presentation/screens/notices/notice_detail_screen.dart';
import '../../presentation/screens/support/ticket_detail_screen.dart';
import '../../presentation/screens/calendar/calendar_screen.dart';
import '../../presentation/screens/timetable/timetable_screen.dart';
import '../../presentation/screens/attendance/attendance_screen.dart';
// --- HOMEWORK IMPORTS ---
import '../../presentation/screens/homework/homework_todo_screen.dart';
import '../../presentation/widgets/homework_card.dart'; // This contains HomeworkSubjectsScreen
// --- PROFILE IMPORTS ---
import '../../presentation/screens/profile/personal_details_screen.dart';
import '../../presentation/screens/profile/notification_settings_screen.dart';
import '../../presentation/screens/profile/privacy_security_screen.dart';
import '../../presentation/screens/profile/about_digischool_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String accountSelection = '/account-selection';
  static const String success = '/success';
  static const String dashboard = '/dashboard';
  static const String explore = '/explore';
  static const String multimedia = '/multimedia';
  static const String paymentSuccess = '/payment-success';
  static const String paymentPage = '/payment-page';
  static const String support = '/support';
  static const String createTicket = '/create-ticket';
  static const String noticeBoard = '/notice-board';
  static const String noticeDetail = '/notice-detail';
  static const String ticketDetail = '/ticket-detail';
  static const String calendar = '/calendar';
  static const String timetable = '/timetable';
  static const String attendance = '/attendance';
  static const String fees = '/fees';
  static const String academics = '/academics';

  // --- NEW HOMEWORK ROUTES ---
  static const String homework = '/homework';
  static const String homeworkSubjects = '/homework-subjects';

  // --- PROFILE ROUTES ---
  static const String personalDetails = '/personal-details';
  static const String notificationSettings = '/notification-settings';
  static const String privacySecurity = '/privacy-security';
  static const String aboutDigiSchool = '/about-digischool';
  // The appearanceSettings route is no longer needed

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _createRoute(const SplashScreen());
      case login:
        return _createRoute(const LoginScreen());
      case accountSelection:
        return _createRoute(const AccountSelectionScreen());
      case success:
        return _createSuccessRoute(const SuccessScreen());
      case dashboard:
        final args = settings.arguments as Map<String, dynamic>?;
        // Use fade-only transition when coming from success screen for better performance
        if (args?['fromSuccess'] == true) {
          return _createFadeRoute(const DashboardScreen());
        }
        return _createRoute(const DashboardScreen());
      case explore:
        return _createRoute(const ExploreScreen());
      case multimedia:
        return _createRoute(const MultimediaScreen());

      case paymentSuccess:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return _createRoute(
          PaymentSuccessScreen(
            amountPaid: args['amountPaid']?.toString() ?? '0.00',
            paymentDate: args['paymentDate'] as DateTime? ?? DateTime.now(),
            paymentMethod: args['paymentMethod']?.toString() ?? 'UPI',
            transactionId: args['transactionId']?.toString() ?? 'N/A',
            status: args['status'] as PaymentStatus? ?? PaymentStatus.pending,
          ),
        );

      case paymentPage:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return _createRoute(
          PaymentPage(
            amount: args['amount']?.toString() ?? '0.00',
            installmentName:
                args['installmentName']?.toString() ?? 'Fee Payment',
          ),
        );

      case support:
        return _createRoute(const SupportScreen());
      case createTicket:
        return _createRoute(const CreateTicketScreen());

      case noticeBoard:
        return _createRoute(const NoticeBoardScreen());
      case noticeDetail:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return _createRoute(NoticeDetailScreen(announcement: args));

      case ticketDetail:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return _createRoute(TicketDetailScreen(ticket: args));

      case calendar:
        return _createRoute(const CalendarScreen());

      case timetable:
        return _createRoute(const TimetableScreen());

      case attendance:
        return _createRoute(const AttendanceScreen());

      case fees:
        return _createRoute(const FeesScreen());

      case academics:
        return _createRoute(const ExamsResultsScreen());

      // --- HOMEWORK CASES ---
      case homework:
        final args = settings.arguments as Map<String, dynamic>?;
        return _createRoute(
          HomeworkTodoScreen(
            filterBySubject: args?['subject'],
          ),
        );

      case homeworkSubjects:
        return _createRoute(const HomeworkSubjectsScreen());

      // --- PROFILE CASES ---
      case personalDetails:
        return _createRoute(const PersonalDetailsScreen());

      case notificationSettings:
        return _createRoute(const NotificationSettingsScreen());

      case privacySecurity:
        return _createRoute(const PrivacySecurityScreen());

      case aboutDigiSchool:
        return _createRoute(const AboutDigiSchoolScreen());

      // The appearanceSettings case is no longer needed

      default:
        return _createRoute(
          const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }

  static PageRouteBuilder _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        var offsetAnimation = animation.drive(tween);
        var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: curve),
        );

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static PageRouteBuilder _createSuccessRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 200),
    );
  }

  static PageRouteBuilder _createFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 250),
    );
  }
}
