import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isis/features/dashboards/vitals_providers.dart';
import 'package:isis/theme/app_colors.dart';
import 'package:isis/util/guardian_env_widget.dart';
import 'package:isis/util/guardian_vitals_widget.dart';

class GuardianDashboardScreen extends ConsumerWidget {
  const GuardianDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vitalsAsync = ref.watch(vitalsStreamProvider);
    final envAsync = ref.watch(environmentStreamProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBar,
        toolbarHeight: 100, // default is 56
        toolbarOpacity: 0.5,
        title: const Text('Panel opiekuna'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            vitalsAsync.when(
              data: (vitals) {
                return Padding(
                  padding: const EdgeInsets.only(
                    top: 20.0,
                    left: 20.0,
                    right: 20.0,
                  ),
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 1 / 1.2,
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 0,

                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    children: [
                      GuardianVitalsWidget(
                        iconPath: "lib/images/tetno_figma.png",
                        title: "Tętno",
                        value: vitals.heartRate.toStringAsFixed(0),
                        color: AppColors.widget1,
                        unit: "bpm",
                      ),
                      GuardianVitalsWidget(
                        iconPath: "lib/images/saturacja_figma.png",
                        title: "Saturacja",
                        value: vitals.spo2.toStringAsFixed(0),
                        color: AppColors.widget2,
                        unit: "%",
                      ),
                      GuardianVitalsWidget(
                        iconPath: "lib/images/temp_figma.png",
                        title: "Temperatura",
                        value: vitals.bodyTemp?.toStringAsFixed(1) ?? '-',
                        color: AppColors.widget3,
                        unit: "°C",
                      ),
                      GuardianVitalsWidget(
                        iconPath: "lib/images/tetno_figma.png",
                        title: "Kroki",
                        value: vitals.steps.toString(),
                        color: AppColors.widget4,
                        unit: "kroki",
                      ),
                    ],
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Błąd: $e')),
            ),
            envAsync.when(
              data: (env) {
                return GuardianEnvWidget(
                  time: '12:45 10.06.2024', //TODO dynamic time
                  co2: env.co2.toStringAsFixed(0),
                  co: env.co.toStringAsFixed(2),
                  temperature: env.temperature.toStringAsFixed(1),
                  humidity: env.humidity.toStringAsFixed(1),
                  pressure: env.pressure.toStringAsFixed(0),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Błąd: $e')),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
