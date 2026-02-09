
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/sermon_detail_screen.dart';
import 'screens/admin/login_screen.dart';
import 'screens/admin/dashboard_screen.dart';
import 'screens/admin/manage_sermons.dart';
import 'screens/admin/manage_announcements.dart';
import 'screens/admin/manage_about.dart';
import 'models/sermon.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String sermonDetail = '/sermon_detail';
  static const String adminLogin = '/admin_login';
  static const String adminDashboard = '/admin_dashboard';
  static const String manageSermons = '/manage_sermons';
  static const String manageAnnouncements = '/manage_announcements';
  static const String manageAbout = '/manage_about';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case sermonDetail:
        final sermon = settings.arguments as Sermon;
        return MaterialPageRoute(builder: (_) => SermonDetailScreen(sermon: sermon));
      case adminLogin:
        return MaterialPageRoute(builder: (_) => const AdminLoginScreen());
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      case manageSermons:
        return MaterialPageRoute(builder: (_) => const ManageSermonsScreen());
      case manageAnnouncements:
        return MaterialPageRoute(builder: (_) => const ManageAnnouncementsScreen());
      case manageAbout:
        return MaterialPageRoute(builder: (_) => const ManageAboutScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
