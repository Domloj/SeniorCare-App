// lib/domain/models/vital_signs.dart
class VitalSigns {
  final int heartRate; // tętno
  final int spo2; // saturacja
  final double bodyTemp; // temperatura ciała (opcjonalna)
  final int steps;
  final DateTime timestamp;

  const VitalSigns({
    required this.heartRate,
    required this.spo2,
    required this.bodyTemp,
    required this.steps,
    required this.timestamp,
  });
}
