import 'package:flutter/foundation.dart';

/// Override with: flutter run --dart-define=API_BASE_URL=http://192.168.1.10:3000/api/v1
const _override = String.fromEnvironment('API_BASE_URL');

String get apiBaseUrl {
  if (_override.isNotEmpty) return _override;
  // The Android emulator reaches the host machine at 10.0.2.2.
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    return 'http://10.0.2.2:3000/api/v1';
  }
  return 'http://localhost:3000/api/v1';
}
