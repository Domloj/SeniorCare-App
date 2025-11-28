// lib/features/dashboard/presentation/senior_dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isis/features/dashboards/vitals_providers.dart';


class SeniorDashboardScreen extends ConsumerWidget {
  const SeniorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vitalsAsync = ref.watch(vitalsStreamProvider);
    final envAsync = ref.watch(environmentStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel seniora'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Parametry życiowe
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
                    ],
                  ),
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Błąd: $e'),
            ),

            const SizedBox(height: 16),

            // Środowisko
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
                          'Temperatura: ${env.temperature.toStringAsFixed(1)} °C'),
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

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // tutaj kiedyś wyślesz alert "Wezwij pomoc" do backendu / MQTT
                },
                child: const Text(
                  'WEZWIJ POMOC',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
