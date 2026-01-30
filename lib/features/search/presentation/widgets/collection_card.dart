import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CollectionCard extends StatelessWidget {
  final String title;
  final String category;
  final List<String> imageUrls; // Needs exactly 3 images

  const CollectionCard({
    super.key,
    required this.title,
    required this.category,
    required this.imageUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280, // Fixed width for horizontal scrolling
      margin: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The 3-Image Collage
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 160,
              child: Row(
                children: [
                  // Big Image (Left)
                  Expanded(
                    flex: 2,
                    child: CachedNetworkImage(
                      imageUrl: imageUrls[0],
                      fit: BoxFit.cover,
                      height: double.infinity,
                    ),
                  ),
                  const SizedBox(width: 2),
                  // Two Small Images (Right)
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Expanded(
                          child: CachedNetworkImage(
                            imageUrl: imageUrls[1],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Expanded(
                          child: CachedNetworkImage(
                            imageUrl: imageUrls[2],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Text Info
          Text(
            category,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
