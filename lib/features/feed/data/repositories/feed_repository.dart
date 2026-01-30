import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../domain/entities/pin.dart';

class FeedRepository {
  final Dio _dio = Dio();
  final String _apiKey = dotenv.env['PEXELS_API_KEY'] ?? '';

  Future<List<Pin>> getFeed() async {
    if (_apiKey.isEmpty) {
      throw Exception("PEXELS_API_KEY is missing in .env");
    }

    try {
      final response = await _dio.get(
        'https://api.pexels.com/v1/curated?per_page=80',
        options: Options(headers: {'Authorization': _apiKey}),
      );

      final List data = response.data['photos'];
      return data.map((json) => Pin.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Failed to load pins: $e');
    }
  }
}
