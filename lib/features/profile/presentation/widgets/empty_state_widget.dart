import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onJsPressed;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onJsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. Illustration Circle
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200], // Light grey background
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 60, color: Colors.grey[800]),
            ),
            const SizedBox(height: 24),

            // 2. Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            // 3. Subtitle
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54, // Grey text
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),

            // 4. Red Action Button
            FilledButton(
              onPressed: onJsPressed,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE60023), // Pinterest Red
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: Text(
                buttonText,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
