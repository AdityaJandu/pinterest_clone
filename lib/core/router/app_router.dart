import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinterest_clone/features/auth/presentation/screens/signup_screen.dart';
import 'package:pinterest_clone/features/create/presentation/screens/create_screen.dart';
import 'package:pinterest_clone/features/feed/domain/entities/pin.dart';
import 'package:pinterest_clone/features/inbox/presentation/screens/inbox_screen.dart';
import 'package:pinterest_clone/features/pin_details/presentation/screens/pin_detail_screen.dart';
import 'package:pinterest_clone/features/profile/presentation/screens/settings_screen.dart';
import 'package:pinterest_clone/features/search/presentation/screens/search_screen.dart';

// Screens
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
      final isSigningUp = state.uri.path == '/signup'; // <--- Allow this!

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

          // Create
          GoRoute(
            path: '/create',
            builder: (context, state) => const CreateScreen(),
          ),

          // Inbox
          GoRoute(
            path: '/inbox',
            builder: (context, state) => const InboxScreen(),
          ),
        ],
      ),

      GoRoute(
        path: '/pin_detail',
        parentNavigatorKey:
            _rootNavigatorKey, // Important: Covers the entire screen
        builder: (context, state) {
          // We pass the Pin object directly for instant loading
          final pin = state.extra as Pin;
          return PinDetailScreen(pin: pin);
        },
      ),

      //  SETTINGS ROUTE
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
