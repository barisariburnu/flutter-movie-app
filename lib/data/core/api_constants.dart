import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  static const String BASE_URL = 'api.themoviedb.org';
  
  /// TMDb API Key loaded from environment variables
  /// Get your API key from: https://www.themoviedb.org/settings/api
  static String get API_KEY {
    final apiKey = dotenv.env['TMDB_API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'your_api_key_here') {
      throw Exception(
        'TMDb API key not configured! Please:\n'
        '1. Copy .env.example to .env\n'
        '2. Add your TMDb API key to .env file\n'
        '3. Get your API key from: https://www.themoviedb.org/settings/api',
      );
    }
    return apiKey;
  }
  
  static const String BASE_IMAGE_URL = 'https://image.tmdb.org/t/p/w500';
}
