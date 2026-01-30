import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/feed/domain/entities/pin.dart';
import '../../features/inbox/presentation/screens/inbox_screen.dart';
import '../../features/inbox/presentation/screens/messages_screen.dart';
import '../../features/pin_details/presentation/screens/pin_detail_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/shell/presentation/screens/shell_screen.dart';
import '../../features/feed/presentation/screens/feed_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

// Navigator Keys
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',

    // 1. Redirect Logic (The Guard)
    // 1. UPDATED REDIRECT GUARD
    redirect: (context, state) {
      final auth = ClerkAuth.of(context);
      // Check standard Clerk user property
      final isLoggedIn = auth.user != null;

      final isLoggingIn = state.uri.path == '/login';
      final isSigningUp = state.uri.path == '/signup';

      // If NOT logged in & NOT on a public page -> Go to Login
      if (!isLoggedIn && !isLoggingIn && !isSigningUp) {
        return '/login';
      }

      // If Logged in & trying to see Auth pages -> Go Home
      if (isLoggedIn && (isLoggingIn || isSigningUp)) {
        return '/';
      }

      return null;
    },

    routes: [
      // 2. Login Route
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      // 3. App Shell (Bottom Nav)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return ShellScreen(child: child);
        },
        routes: [
          // Feed
          GoRoute(
            path: '/',
            builder: (context, state) => const FeedScreen(),
          ),

          // Search (Placeholder)
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),

          // Profile
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),

          // Sign up
          GoRoute(
            path: '/signup',
            builder: (context, state) => const SignUpScreen(),
          ),

          // Inbox
          GoRoute(
            path: '/inbox',
            builder: (context, state) => const InboxScreen(),
            routes: [
              // Sub-route: /inbox/messages
              GoRoute(
                path: '/messages',
                builder: (context, state) => const MessagesScreen(),
              ),
            ],
          ),
        ],
      ),

      // PIN DETAILS
      GoRoute(
        path: '/pin_detail',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final pin = state.extra as Pin;
          return PinDetailScreen(pin: pin);
        },
      ),

      // SETTINGS ROUTE
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
