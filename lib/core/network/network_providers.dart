import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'https://api.pexels.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
});

final pexelsApiKeyProvider = Provider<String>((ref) {
  final apiKey = dotenv.env['PEXELS_API_KEY'];

  if (apiKey == null || apiKey.isEmpty) {
    throw Exception('PEXELS_API_KEY is missing in .env');
  }

  return apiKey;
});
