import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';

import '../providers/search_provider.dart';
import '../../../feed/domain/entities/pin.dart';
import '../widgets/collection_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);

    final topic1 = ref.watch(topic1Provider);
    final topic2 = ref.watch(topic2Provider);

    final isSearching = state.query.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _SearchBar(
              controller: _controller,
              isSearching: isSearching,
              onSearch: (q) => ref.read(searchProvider.notifier).search(q),
              onClear: () {
                _controller.clear();
                ref.read(searchProvider.notifier).clearSearch();
              },
            ),
            if (isSearching)
              _SearchResults(state: state)
            else
              _ExploreDashboard(
                topic1: topic1,
                topic2: topic2,
              ),
          ],
        ),
      ),
    );
  }
}

/// ----------------------------
/// SEARCH BAR
/// ----------------------------
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isSearching;
  final ValueChanged<String> onSearch;
  final VoidCallback onClear;

  const _SearchBar({
    required this.controller,
    required this.isSearching,
    required this.onSearch,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      floating: true,
      pinned: true,
      elevation: 0,
      title: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(24),
        ),
        child: TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          onSubmitted: onSearch,
          decoration: InputDecoration(
            hintText: "Search for ideas",
            prefixIcon: const Icon(Icons.search),
            suffixIcon: isSearching
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onClear,
                  )
                : const Icon(Icons.camera_alt),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}

/// ----------------------------
/// SEARCH RESULTS
/// ----------------------------
class _SearchResults extends StatelessWidget {
  final SearchState state;

  const _SearchResults({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.results.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text("No results found")),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(8),
      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childCount: state.results.length,
        itemBuilder: (_, index) {
          final pin = state.results[index];
          return GestureDetector(
            onTap: () => context.push('/pin_detail', extra: pin),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: pin.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ----------------------------
/// EXPLORE DASHBOARD
/// ----------------------------
class _ExploreDashboard extends ConsumerWidget {
  final String topic1;
  final String topic2;

  const _ExploreDashboard({
    required this.topic1,
    required this.topic2,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverList(
      delegate: SliverChildListDelegate.fixed([
        const SizedBox(height: 16),
        _CollectionsRow(),
        const SizedBox(height: 24),
        _TopicSection(title: "$topic1 ideas", provider: topic1FeedProvider),
        const SizedBox(height: 24),
        _TopicSection(
            title: "$topic2 inspiration", provider: topic2FeedProvider),
        const SizedBox(height: 40),
      ]),
    );
  }
}

/// ----------------------------
/// COLLECTIONS ROW
/// ----------------------------
class _CollectionsRow extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _DynamicCollection(
            provider: fashionProvider,
            title: "Winter Styling",
            category: "Fashion",
          ),
          _DynamicCollection(
            provider: homeDecorProvider,
            title: "Dream Kitchens",
            category: "Home Decor",
          ),
        ],
      ),
    );
  }
}

/// ----------------------------
/// TOPIC SECTION
/// ----------------------------
class _TopicSection extends ConsumerWidget {
  final String title;
  final FutureProvider<List<Pin>> provider;

  const _TopicSection({required this.title, required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        _HorizontalPins(provider: provider),
      ],
    );
  }
}

/// ----------------------------
/// HORIZONTAL LIST
/// ----------------------------
class _HorizontalPins extends ConsumerWidget {
  final FutureProvider<List<Pin>> provider;

  const _HorizontalPins({required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(provider).when(
          data: (pins) => SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: pins.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CachedNetworkImage(
                    imageUrl: pins[i].imageUrl,
                    width: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          loading: () => const SizedBox(
              height: 160, child: Center(child: CircularProgressIndicator())),
          error: (e, _) {
            debugPrint(e.toString());
            return const SizedBox.shrink();
          },
        );
  }
}

class _DynamicCollection extends ConsumerWidget {
  final FutureProvider<List<Pin>> provider;
  final String title;
  final String category;

  const _DynamicCollection({
    required this.provider,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(provider).when(
          data: (pins) {
            if (pins.length < 3) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CollectionCard(
                title: title,
                category: category,
                imageUrls: [
                  pins[0].imageUrl,
                  pins[1].imageUrl,
                  pins[2].imageUrl,
                ],
              ),
            );
          },
          loading: () => Container(
            width: 280,
            margin: const EdgeInsets.only(right: 12),
            color: Colors.grey[100],
          ),
          error: (e, _) {
            debugPrint(e.toString());
            return const SizedBox.shrink();
          },
        );
  }
}
