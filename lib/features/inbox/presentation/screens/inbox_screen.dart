import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/dialogs_utils.dart';
import '../../../../core/widgets/not_available_dialog.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Inbox",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION 1: MESSAGES PREVIEW ---
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Messages",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  GestureDetector(
                    onTap: () =>
                        context.push('/inbox/messages'), // Navigate to sub-page
                    child: const Row(
                      children: [
                        Text("See all",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Icon(Icons.chevron_right, size: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Invite Friend Tile
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    color: Colors.grey[200], shape: BoxShape.circle),
                child: const Icon(Icons.person_add, color: Colors.black),
              ),
              title: const Text("Invite your friends",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Connect to start chatting"),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              onTap: () {
                showNotAvailableDialog(context);
              },
            ),

            const SizedBox(height: 24),

            // --- SECTION 2: UPDATES ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("Updates",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),

            // Empty State Illustration
            Center(
              child: Column(
                children: [
                  // Approximate the "Bottle" illustration with icons
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            shape: BoxShape.circle,
                          ),
                        ),
                        const Icon(Icons.mark_email_unread_outlined,
                            size: 64, color: Colors.blue),
                        Positioned(
                          right: 30,
                          bottom: 30,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                color: Colors.red, shape: BoxShape.circle),
                            child: const Icon(Icons.bolt,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Text
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 48.0),
                    child: Text(
                      "Updates show activity on your Pins and boards and give you tips on topics to explore. They'll be here soon.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.grey, fontSize: 14, height: 1.5),
                    ),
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
