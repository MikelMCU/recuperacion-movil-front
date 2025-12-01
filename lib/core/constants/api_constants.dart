class ApiConstants {
  // Base URL - cambiar según tu servidor backend
  static const String baseUrl = 'http://localhost:8081/api';

  // Endpoints
  static const String studentsEndpoint = '$baseUrl/students';
  static const String coursesEndpoint = '$baseUrl/courses';
  static const String creditsEndpoint = '$baseUrl/credits';

  // Timeout
  static const int timeoutDuration = 30; // segundos
}
