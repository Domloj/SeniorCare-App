import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isis/features/dashboards/guardian_dashboard_screen.dart';
import 'package:isis/features/dashboards/senior_dashboard_screen.dart';
import 'package:isis/features/role_selection/presentation/role_selection_screen.dart';

void main() {
  runApp(const ProviderScope(child: IsisApp()));
}

class IsisApp extends StatelessWidget {
  const IsisApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ISIS',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 20, 80, 90)),
      ),
      home: const RoleSelectionScreen(),
      routes: {
        '/seniorDashboard': (context) => SeniorDashboardScreen(),
        '/caregiverDashboard': (context) => GuardianDashboardScreen()
      },
    );
  }
}

