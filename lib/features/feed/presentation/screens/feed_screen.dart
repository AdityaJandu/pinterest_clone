import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import '../providers/feed_provider.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedState = ref.watch(feedProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 1. CUSTOM APP BAR (Matches Screenshot)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // "For you" Tab
                  Column(
                    children: [
                      const Text(
                        "For you",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // The little black line under "For you"
                      Container(
                        height: 3,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),

                  // "Pencil" / Filter Icon
                  // Removed standard app bar to make this custom
                  // but kept the layout clean.
                ],
              ),
            ),

            // 2. THE MASONRY GRID
            Expanded(
              child: feedState.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(color: Color(0xFFE60023)),
                ),
                error: (err, stack) => Center(child: Text('Error: $err')),
                data: (pins) {
                  return MasonryGridView.count(
                    // Padding around the grid
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    itemCount: pins.length,
                    itemBuilder: (context, index) {
                      final pin = pins[index];
                      return GestureDetector(
                        onTap: () {
                          // Navigate to detail, passing the pin object
                          context.push('/pin_detail', extra: pin);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // The Image Card
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Stack(
                                children: [
                                  CachedNetworkImage(
                                    imageUrl: pin.imageUrl,
                                    placeholder: (context, url) => Container(
                                      color: Colors.grey[200],
                                      height: 200, // Placeholder height
                                    ),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    bottom: 8,
                                    right: 8,
                                    child: Icon(
                                      Icons.more_horiz,
                                      color: Colors.white.withOpacity(0.8),
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
