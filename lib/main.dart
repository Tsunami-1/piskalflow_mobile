import 'package:flutter/material.dart';
import 'controllers/navigation_controller.dart';
import 'shared/theme/app_theme.dart';

void main() {
  runApp(const PiskalFlowApp());
}

class PiskalFlowApp extends StatelessWidget {
  const PiskalFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PiskalFlow Mobile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: NavigationController.splash,
      onGenerateRoute: NavigationController.onGenerateRoute,
    );
  }
}