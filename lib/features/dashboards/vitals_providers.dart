// lib/features/dashboard/application/vitals_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isis/core/di/providers.dart';
import 'package:isis/domain/models/environment_data.dart';
import 'package:isis/domain/models/vital_signs.dart';


final vitalsStreamProvider =
    StreamProvider.autoDispose<VitalSigns>((ref) {
  final repo = ref.watch(healthRepositoryProvider);
  // na razie na sztywno "senior-1"
  return repo.watchCurrentVitals('senior-1');
});

final environmentStreamProvider =
    StreamProvider.autoDispose<EnvironmentData>((ref) {
  final repo = ref.watch(healthRepositoryProvider);
  return repo.watchEnvironment('senior-1');
});
