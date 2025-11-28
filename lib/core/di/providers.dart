// lib/core/di/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:isis/data/mock/mock_health_repository.dart';
import 'package:isis/domain/repositories/health_repository.dart';

final healthRepositoryProvider = Provider<HealthRepository>((ref) {
  return MockHealthRepository();
});
