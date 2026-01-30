import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../create/presentation/widgets/create_bottom_sheet.dart';

class ShellScreen extends StatelessWidget {
  final Widget child;

  const ShellScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: NavigationBar(
          selectedIndex: _calculateSelectedIndex(context),
          onDestinationSelected: (index) => _onItemTapped(index, context),
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          height: 60,
          elevation: 0,
          destinations: const [
            // 0. Home
            NavigationDestination(
              icon: Icon(Icons.home_outlined, size: 28),
              selectedIcon: Icon(Icons.home, size: 28, color: Colors.black),
              label: 'Home',
            ),
            // 1. Search
            NavigationDestination(
              icon: Icon(Icons.search, size: 28),
              selectedIcon: Icon(Icons.search, size: 28, color: Colors.black),
              label: 'Search',
            ),
            // 2. Create (Action Button)
            NavigationDestination(
              icon: Icon(Icons.add, size: 28),
              selectedIcon: Icon(Icons.add, size: 28, color: Colors.black),
              label: 'Create',
            ),
            // 3. Inbox
            NavigationDestination(
              icon: Icon(CupertinoIcons.chat_bubble, size: 26),
              selectedIcon: Icon(CupertinoIcons.chat_bubble_fill,
                  size: 26, color: Colors.black),
              label: 'Inbox',
            ),
            // 4. Saved / Profile
            NavigationDestination(
              icon: CircleAvatar(
                radius: 12,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 16, color: Colors.white),
              ),
              label: 'Saved',
            ),
          ],
        ),
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/search')) return 1;

    if (location.startsWith('/inbox')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0; // Default to Home
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/search');
        break;
      case 2:
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => const CreateBottomSheet(),
        );
        break;
      case 3:
        context.go('/inbox');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }
}
