import 'package:dio/dio.dart';
import '../../domain/entities/pin.dart';
import '../../domain/repositories/feed_repository.dart';

class FeedRepositoryImpl implements FeedRepository {
  final Dio dio;
  final String apiKey;

  FeedRepositoryImpl({
    required this.dio,
    required this.apiKey,
  });

  @override
  Future<List<Pin>> getFeed() async {
    try {
      final response = await dio.get(
        '/v1/curated',
        queryParameters: {
          'per_page': 80,
        },
        options: Options(
          headers: {
            'Authorization': apiKey,
          },
        ),
      );

      final List photos = response.data['photos'];
      return photos.map((json) => Pin.fromMap(json)).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['error'] ?? 'Failed to load feed',
      );
    }
  }

  @override
  Future<List<Pin>> searchPins(String query) async {
    try {
      final response = await dio.get(
        '/v1/search',
        queryParameters: {
          'query': query,
          'per_page': 20,
        },
        options: Options(
          headers: {
            'Authorization': apiKey,
          },
        ),
      );

      final List photos = response.data['photos'];
      return photos.map((json) => Pin.fromMap(json)).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['error'] ?? 'Search failed',
      );
    }
  }
}
