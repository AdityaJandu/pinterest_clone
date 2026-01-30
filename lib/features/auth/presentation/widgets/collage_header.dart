import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CollageHeader extends StatelessWidget {
  const CollageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 380, // Takes up top half of screen
      width: double.infinity,
      child: Stack(
        children: [
          // 1. Top Left (Interior)
          Positioned(
            top: -20,
            left: -30,
            child: _CollageImage(
              url:
                  'https://images.pexels.com/photos/1571460/pexels-photo-1571460.jpeg',
              width: 160,
              height: 200,
            ),
          ),
          // 2. Top Right (Face/Makeup)
          Positioned(
            top: -20,
            right: -30,
            child: _CollageImage(
              url:
                  'https://images.pexels.com/photos/3738341/pexels-photo-3738341.jpeg',
              width: 120,
              height: 150,
            ),
          ),
          // 3. Bottom Left (Food)
          Positioned(
            bottom: -20,
            left: -40,
            child: _CollageImage(
              url:
                  'https://images.pexels.com/photos/376464/pexels-photo-376464.jpeg',
              width: 150,
              height: 150,
              radius: 100, // Circular crop like the pancakes in screenshot
            ),
          ),
          // 4. Bottom Right (Vase)
          Positioned(
            bottom: -30,
            right: -30,
            child: _CollageImage(
              url:
                  'https://images.pexels.com/photos/6707628/pexels-photo-6707628.jpeg',
              width: 140,
              height: 160,
            ),
          ),
          // 5. CENTER HERO (Woman in Green)
          // Positioned slightly off center to match screenshot
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Center(
              child: _CollageImage(
                url:
                    'https://images.pexels.com/photos/1036623/pexels-photo-1036623.jpeg',
                width: 180,
                height: 240,
                radius: 32, // More rounded
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CollageImage extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  final double radius;

  const _CollageImage({
    required this.url,
    required this.width,
    required this.height,
    this.radius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(color: Colors.grey[200]),
        errorWidget: (_, __, ___) => Container(color: Colors.grey[300]),
      ),
    );
  }
}
