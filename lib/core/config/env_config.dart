/// Environment configuration using compile-time constants
/// Pass values via: flutter run --dart-define=GOOGLE_SERVER_CLIENT_ID=your_id
class EnvConfig {
  // Google Sign-In
  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue: '',
  );

  // Add more environment variables as needed
  // static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');
}
