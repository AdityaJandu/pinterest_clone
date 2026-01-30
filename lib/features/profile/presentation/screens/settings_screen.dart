import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ClerkAuth.of(context).user;
    final initial =
        user?.firstName?.isNotEmpty == true ? user!.firstName![0] : "A";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Your account"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFFFCC80),
                    child: Text(
                      initial,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.firstName ?? "User",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        "@${user?.username ?? 'username'}",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Buttons Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        shape: const StadiumBorder(),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                      child: const Text("View profile",
                          style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        shape: const StadiumBorder(),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                      child: const Text("Share profile",
                          style: TextStyle(color: Colors.black)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Settings List
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text("Settings",
                  style: TextStyle(fontWeight: FontWeight.w600)),
            ),

            _SettingsTile(title: "Account management", onTap: () {}),
            _SettingsTile(title: "Profile visibility", onTap: () {}),
            _SettingsTile(title: "Refine your recommendations", onTap: () {}),
            _SettingsTile(title: "Claimed external accounts", onTap: () {}),
            _SettingsTile(title: "Social permissions", onTap: () {}),
            _SettingsTile(title: "Notifications", onTap: () {}),
            _SettingsTile(title: "Privacy and data", onTap: () {}),
            _SettingsTile(title: "Reports and violations center", onTap: () {}),

            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child:
                  Text("Login", style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            _SettingsTile(title: "Add account", onTap: () {}),
            _SettingsTile(title: "Security", onTap: () {}),
            _SettingsTile(
              title: "Log out",
              onTap: () async {
                await ClerkAuth.of(context).signOut();
                if (context.mounted) context.go('/login');
              },
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _SettingsTile({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}
