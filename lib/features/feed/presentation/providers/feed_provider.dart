import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/feed_repository.dart';
import '../../domain/entities/pin.dart';

// 1. The Repository Provider
final feedRepositoryProvider = Provider((ref) => FeedRepository());

// 2. The Data Provider (AsyncValue handles loading/error states for us)
final feedProvider = FutureProvider<List<Pin>>((ref) async {
  final repository = ref.watch(feedRepositoryProvider);
  return repository.getFeed();
});
