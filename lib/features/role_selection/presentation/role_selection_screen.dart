// lib/features/role_selection/presentation/role_selection_screen.dart
import 'package:flutter/material.dart';
// import 'package:isis/features/dashboards/senior_dashboard_screen.dart';
// import 'package:isis/features/dashboards/guardian_dashboard_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Wybierz tryb",
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 42, 59, 76),
                ),
              ),
              const SizedBox(height: 100),

              //* Senior
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/seniorDashboard');
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 239, 224),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: const Center(
                    child: Text(
                      "Senior",
                      style: TextStyle(
                        color: Color.fromARGB(255, 42, 59, 76),
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              //* Opiekun
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/caregiverDashboard');
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 208, 240, 238),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: const Center(
                    child: Text(
                      "Opiekun",
                      style: TextStyle(
                        color: Color.fromARGB(255, 42, 59, 76),
                        fontSize: 20,
                      ),
                    ),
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
