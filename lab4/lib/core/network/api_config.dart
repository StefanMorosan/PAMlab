class ApiConfig {
  ApiConfig._();

  static const baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v3';
  static const feedPath = '/feed';
  static const detailsPath = '/feed/details';

  // Serverul de pe Render "adoarme" și prima cerere poate dura mult.
  static const timeout = Duration(seconds: 40);
}
