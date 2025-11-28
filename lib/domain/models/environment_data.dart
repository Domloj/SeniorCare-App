// lib/domain/models/environment_data.dart
class EnvironmentData {
  final double co2;
  final double co;
  final double temperature;
  final double humidity;
  final double pressure;
  final DateTime timestamp;

  const EnvironmentData({
    required this.co2,
    required this.co,
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.timestamp,
  });
}
