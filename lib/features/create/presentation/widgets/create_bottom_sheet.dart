import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinterest_clone/core/widgets/not_available_dialog.dart';

import '../../../../core/utils/dialogs_utils.dart';

class CreateBottomSheet extends StatelessWidget {
  const CreateBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          // 1. Header (X Icon)
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(top: 10, left: 10),
              child: IconButton(
                icon: const Icon(Icons.close, size: 28),
                onPressed: () => context.pop(),
              ),
            ),
          ),

          const Text(
            "Start creating now",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 32),

          // 3. Options Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _CreateOption(
                icon: Icons.push_pin,
                label: "Pin",
                onTap: () {
                  context.pop();
                },
              ),
              _CreateOption(
                icon: Icons.content_cut, // Scissors for Collage
                label: "Collage",
                onTap: () {
                  context.pop();
                },
              ),
              _CreateOption(
                icon: Icons.dashboard_customize,
                label: "Board",
                onTap: () {
                  context.pop();
                  // Show "Create Board" Dialog logic here
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _CreateOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CreateOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Will be changed to onTap when functions will be ready...
        context.pop();
        showNotAvailableDialog(context);
      },
      child: Column(
        children: [
          // The Square Icon Button
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Icon(icon, size: 20, color: Colors.black),
          ),
          const SizedBox(height: 8),
          // Label
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
