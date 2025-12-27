// lib/data/mock/mock_health_repository.dart
import 'dart:async';
import 'dart:math';

import 'package:isis/domain/models/vital_signs.dart';
import 'package:isis/domain/models/environment_data.dart';
import 'package:isis/domain/repositories/health_repository.dart';

class MockHealthRepository implements HealthRepository {
  final _random = Random();

  @override
  Stream<VitalSigns> watchCurrentVitals(String seniorId) async* {
    while (true) {
      await Future.delayed(const Duration(seconds: 1));
      yield VitalSigns(
        heartRate: 60 + _random.nextInt(30), // 60–89 bpm
        spo2: 95 + _random.nextInt(5), // 95–99 %
        bodyTemp: 36.0 + _random.nextDouble(), // np. 36.0–37.0
        steps: 1234,
        timestamp: DateTime.now(),
      );
    }
  }

  @override
  Stream<EnvironmentData> watchEnvironment(String seniorId) async* {
    while (true) {
      await Future.delayed(const Duration(seconds: 5));
      yield EnvironmentData(
        co2: 400 + _random.nextDouble(), // ppm
        co: _random.nextDouble(), // symboliczna wartość
        temperature: 20 + _random.nextDouble() * 5,
        humidity: 40 + _random.nextDouble() * 20,
        pressure: 1000 + _random.nextDouble() * 20,
        timestamp: DateTime.now(),
      );
    }
  }
}
