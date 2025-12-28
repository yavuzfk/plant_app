class ApiConstants {
  ApiConstants._();

  // Base URLs
  static const String baseUrl = 'https://dummy-api-jtg6bessta-ey.a.run.app';

  // Endpoints
  static const String categoriesEndpoint = '/getCategories';
  static const String questionsEndpoint = '/getQuestions';

  // Full URLs
  static const String categoriesUrl = '$baseUrl$categoriesEndpoint';
  static const String questionsUrl = '$baseUrl$questionsEndpoint';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
}

