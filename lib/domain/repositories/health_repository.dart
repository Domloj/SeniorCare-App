// lib/domain/repositories/health_repository.dart
import 'package:isis/domain/models/environment_data.dart';
import 'package:isis/domain/models/vital_signs.dart';

abstract class HealthRepository {
  Stream<VitalSigns> watchCurrentVitals(String seniorId);
  Stream<EnvironmentData> watchEnvironment(String seniorId);
}
