import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/dialogs_utils.dart';
import '../widgets/empty_state_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get User Initial for the avatar
    final user = ClerkAuth.of(context).user;
    final initial = user?.firstName?.isNotEmpty == true
        ? user!.firstName![0].toUpperCase()
        : "X";

    return DefaultTabController(
      length: 3, // Pins, Boards, Collages
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () => context.push('/settings'), // Go to Settings
              child: CircleAvatar(
                backgroundColor: const Color(0xFFFFCC80), // Orange/Skin tone
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ),
          // The Tab Bar centered in the AppBar
          title: const TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            dividerColor: Colors.transparent, // Remove line below tabs
            tabs: [
              Tab(text: "Pins"),
              Tab(text: "Boards"),
              Tab(text: "Collages"),
            ],
          ),
        ),
        body: Column(
          children: [
            // 1. Search Bar & Plus Icon
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          hintText: "Search your Pins",
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.add, size: 32, color: Colors.black),
                ],
              ),
            ),

            // 2. The Tab Content (Empty States)
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: Pins
                  EmptyStateWidget(
                    icon: Icons.push_pin, // Approximating the pins illustration
                    title: "Save what inspires you",
                    subtitle:
                        "Saving Pins is Pinterest's superpower. Browse Pins, save what you love, find them here to get inspired all over again.",
                    buttonText: "Explore Pins",
                    onJsPressed: () => context.go('/'), // Go to Feed
                  ),

                  // Tab 2: Boards
                  EmptyStateWidget(
                    icon: Icons.dashboard_customize, // Corkboard approximation
                    title: "Organize your ideas",
                    subtitle:
                        "Pins are sparks of inspiration. Boards are where they live. Create boards to organize your Pins your way.",
                    buttonText: "Create a board",
                    onJsPressed: () {
                      showNotAvailableDialog(context);
                    },
                  ),

                  // Tab 3: Collages
                  EmptyStateWidget(
                    icon: Icons.cut, // Scissors illustration
                    title: "Make your first collage",
                    subtitle:
                        "Snip-and-paste the best parts of your favorite Pins to create something completely new.",
                    buttonText: "Create collage",
                    onJsPressed: () {
                      showNotAvailableDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
