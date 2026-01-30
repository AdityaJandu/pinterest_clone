import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_providers.dart';
import '../../domain/entities/pin.dart';
import '../../domain/repositories/feed_repository.dart';
import '../../data/repositories/feed_repository_impl.dart';

// Repository Provider
final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return FeedRepositoryImpl(
    dio: ref.watch(dioProvider),
    apiKey: ref.watch(pexelsApiKeyProvider),
  );
});

// Curated Feed Provider
final feedProvider = FutureProvider<List<Pin>>((ref) async {
  final repository = ref.watch(feedRepositoryProvider);
  return repository.getFeed();
});

// Search Provider
final searchPinsProvider =
    FutureProvider.family<List<Pin>, String>((ref, query) async {
  final repository = ref.watch(feedRepositoryProvider);
  return repository.searchPins(query);
});
