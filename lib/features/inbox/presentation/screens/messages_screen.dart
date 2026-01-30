import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/widgets/not_available_dialog.dart';

import '../../../../core/utils/dialogs_utils.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Messages",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          // 1. "Contacts" header
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text("Contacts",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),

          // 2. Invite Friends Item
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.grey[200], shape: BoxShape.circle),
              child: const Icon(Icons.person_add, color: Colors.black),
            ),
            title: const Text("Invite your friends",
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Connect to start chatting"),
            onTap: () {
              showNotAvailableDialog(context);
            },
          ),
        ],
      ),
    );
  }
}
