// lib/domain/models/vital_signs.dart
class VitalSigns {
  final int heartRate;      // tętno
  final int spo2;           // saturacja
  final double? bodyTemp;   // temperatura ciała (opcjonalna)
  final DateTime timestamp;

  const VitalSigns({
    required this.heartRate,
    required this.spo2,
    this.bodyTemp,
    required this.timestamp,
  });
}
