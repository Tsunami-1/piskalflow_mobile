import 'package:flutter/material.dart';
import '../views/auth/splash_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/verify_account_screen.dart';
import '../views/shell/main_shell.dart';
import '../views/cases/case_detail_screen.dart';

class NavigationController {
  NavigationController._();

  static const String splash = '/';
  static const String login = '/login';
  static const String verifyAccount = '/verify-account';
  static const String mainShell = '/home';
  static const String caseDetail = '/case-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case verifyAccount:
        return MaterialPageRoute(builder: (_) => const VerifyAccountScreen());
      case mainShell:
        final initialTab = settings.arguments is int ? settings.arguments as int : 0;
        return MaterialPageRoute(
          builder: (_) => MainShell(initialIndex: initialTab),
        );
      case caseDetail:
        return MaterialPageRoute(
          builder: (_) => const CaseDetailScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
  
  static void logoutToLogin(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      login,
      (route) => false,
    );
  }
}