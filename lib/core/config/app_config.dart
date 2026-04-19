class AppConfig {
  static const String baseUrl = 
    String.fromEnvironment('BASE_URL', defaultValue: 'http://10.0.2.2:5050');
  static const String appName = 'ATPay';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
}