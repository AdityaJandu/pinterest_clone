import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../../../feed/domain/entities/pin.dart';
import '../../../feed/presentation/providers/feed_provider.dart';

class PinDetailScreen extends ConsumerWidget {
  final Pin pin;

  const PinDetailScreen({super.key, required this.pin});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We reuse the feed provider for "More to explore"
    final relatedPins = ref.watch(feedProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 1. The Image & App Bar
            SliverAppBar(
              expandedHeight: MediaQuery.of(context).size.height *
                  0.75, // Takes 75% of screen
              pinned: false,
              backgroundColor: Colors.white,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: const Icon(Icons.more_horiz, color: Colors.white),
                  ),
                )
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Hero(
                  tag: pin.id, // <--- MAGIC: Matches the tag in Feed
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: pin.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

            // 2. Actions & Text
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // User Info Row
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundImage:
                              NetworkImage('https://i.pravatar.cc/150?img=12'),
                          radius: 18,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "WallpaperHub",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "12k followers",
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                        const Spacer(),
                        // Red Save Button
                        FilledButton(
                          onPressed: () {},
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFE60023),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text("Save",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Title
                    Text(
                      pin.title.isNotEmpty ? pin.title : "Amazing Wallpaper",
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),

                    // Action Icons Row
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.favorite_border, size: 28),
                        Icon(Icons.chat_bubble_outline, size: 28),
                        Icon(Icons.share, size: 28),
                        SizedBox(width: 40), // Spacer
                      ],
                    ),
                    const SizedBox(height: 40),

                    const Text(
                      "More to explore",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // 3. "More to Explore" Grid
            relatedPins.when(
              loading: () => const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator())),
              error: (e, s) => SliverToBoxAdapter(child: Text("Error: $e")),
              data: (pins) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                sliver: SliverMasonryGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childCount: pins.length,
                  itemBuilder: (context, index) {
                    final p = pins[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: p.imageUrl,
                        placeholder: (_, __) =>
                            Container(color: Colors.grey[200], height: 200),
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
