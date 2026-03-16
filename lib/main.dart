import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/planner_screen.dart';
import 'screens/new_task_screen.dart';

void main() => runApp(const ProductivityApp());

class ProductivityApp extends StatelessWidget {
  const ProductivityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProductivityApp',
      theme: appTheme(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (_) => const OnboardingScreen(),
        '/login':      (_) => const LoginScreen(),
        '/dashboard':  (_) => const DashboardScreen(),
        '/planner':    (_) => const PlannerScreen(),
        '/new-task':   (_) => const NewTaskScreen(),
      },
    );
  }
}
