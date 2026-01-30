import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../feed/domain/entities/pin.dart';
import '../../../feed/domain/repositories/feed_repository.dart';
import '../../../feed/presentation/providers/feed_provider.dart';

/// ----------------------------
/// SEARCH STATE
/// ----------------------------
class SearchState {
  final bool isSearching;
  final List<Pin> results;
  final String query;
  final bool isLoading;
  final String? error;

  const SearchState({
    this.isSearching = false,
    this.results = const [],
    this.query = '',
    this.isLoading = false,
    this.error,
  });

  SearchState copyWith({
    bool? isSearching,
    List<Pin>? results,
    String? query,
    bool? isLoading,
    String? error,
  }) {
    return SearchState(
      isSearching: isSearching ?? this.isSearching,
      results: results ?? this.results,
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// ----------------------------
/// SEARCH NOTIFIER
/// ----------------------------
class SearchNotifier extends StateNotifier<SearchState> {
  final FeedRepository repository;

  SearchNotifier(this.repository) : super(const SearchState());

  Future<void> search(String query) async {
    final trimmed = query.trim();

    if (trimmed.isEmpty) {
      state = const SearchState();
      return;
    }

    state = state.copyWith(
      isSearching: true,
      isLoading: true,
      query: trimmed,
      error: null,
    );

    try {
      final pins = await repository.searchPins(trimmed);
      state = state.copyWith(
        results: pins,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        results: [],
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void clearSearch() {
    state = const SearchState();
  }
}

/// ----------------------------
/// SEARCH PROVIDER
/// ----------------------------
final searchProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  final repo = ref.read(feedRepositoryProvider);
  return SearchNotifier(repo);
});

/// ----------------------------
/// GENERIC SEARCH PROVIDER (REUSABLE)
/// ----------------------------
final topicSearchProvider =
    FutureProvider.family<List<Pin>, String>((ref, topic) {
  final repo = ref.read(feedRepositoryProvider);
  return repo.searchPins(topic);
});

/// ----------------------------
/// RANDOM TOPICS LOGIC
/// ----------------------------
const _topics = [
  "Cyberpunk",
  "Minimalism",
  "Retro",
  "Sushi",
  "Coffee",
  "Street Art",
  "Neon",
  "Forest",
  "Ocean",
  "Space",
  "Cats",
  "Dogs",
  "Architecture",
  "Travel",
  "Cars",
];

String _getRandomTopic([String? exclude]) {
  final random = Random();
  String topic;
  do {
    topic = _topics[random.nextInt(_topics.length)];
  } while (topic == exclude);
  return topic;
}

/// ----------------------------
/// EXPLORE DASHBOARD TOPICS
/// ----------------------------
final topic1Provider = StateProvider<String>((ref) {
  return _getRandomTopic();
});

final topic2Provider = StateProvider<String>((ref) {
  final topic1 = ref.read(topic1Provider);
  return _getRandomTopic(topic1);
});

final topic1FeedProvider = FutureProvider<List<Pin>>((ref) {
  final topic = ref.watch(topic1Provider);
  return ref.read(feedRepositoryProvider).searchPins(topic);
});

final topic2FeedProvider = FutureProvider<List<Pin>>((ref) {
  final topic = ref.watch(topic2Provider);
  return ref.read(feedRepositoryProvider).searchPins(topic);
});

/// ----------------------------
/// STATIC COLLECTIONS
/// ----------------------------
final fashionProvider = FutureProvider(
    (ref) => ref.read(feedRepositoryProvider).searchPins("winter fashion"));

final homeDecorProvider = FutureProvider(
    (ref) => ref.read(feedRepositoryProvider).searchPins("interior design"));
