// lib/features/dashboard/presentation/caregiver_dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isis/features/dashboards/vitals_providers.dart';

class GuardianDashboardScreen extends ConsumerWidget {
  const GuardianDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vitalsAsync = ref.watch(vitalsStreamProvider);
    final envAsync = ref.watch(environmentStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel opiekuna'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Możesz dodać np. nazwę seniora tutaj:
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Senior: Jan Kowalski',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Parametry życiowe – to samo co u seniora
            vitalsAsync.when(
              data: (vitals) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Parametry życiowe',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Tętno: ${vitals.heartRate} bpm'),
                      Text('Saturacja: ${vitals.spo2} %'),
                      if (vitals.bodyTemp != null)
                        Text(
                          'Temperatura: ${vitals.bodyTemp!.toStringAsFixed(1)} °C',
                        ),
                      const SizedBox(height: 8),
                      // Text('Kroki: ${vitals.steps}'),
                    ],
                  ),
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Błąd: $e'),
            ),

            const SizedBox(height: 16),

            // Środowisko – to samo co u seniora
            envAsync.when(
              data: (env) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Środowisko',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('CO₂: ${env.co2.toStringAsFixed(0)} ppm'),
                      Text('CO: ${env.co.toStringAsFixed(2)}'),
                      Text(
                        'Temperatura: ${env.temperature.toStringAsFixed(1)} °C',
                      ),
                      Text('Wilgotność: ${env.humidity.toStringAsFixed(1)} %'),
                      Text('Ciśnienie: ${env.pressure.toStringAsFixed(0)} hPa'),
                    ],
                  ),
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Błąd: $e'),
            ),

            const Spacer(),

            // Później np. przycisk do listy alertów
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // tu kiedyś przejdziesz do ekranu alertów / historii
                },
                child: const Text('Zobacz alerty / historię'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
