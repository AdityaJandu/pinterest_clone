import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';

class PinterestCloneApp extends ConsumerWidget {
  const PinterestCloneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Get the Key (Defensive check to prevent crash)
    final clerkKey = dotenv.env['CLERK_PUBLISHABLE_KEY'];
    if (clerkKey == null || clerkKey.isEmpty) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text("🔴 Error: CLERK_PUBLISHABLE_KEY is missing from .env"),
          ),
        ),
      );
    }

    final goRouter = ref.watch(goRouterProvider);

    // 2. Auth Provider stays at the VERY TOP
    return ClerkAuth(
      config: ClerkAuthConfig(
        publishableKey: clerkKey,
        loading: Directionality(
          textDirection: TextDirection.ltr,
          child: Container(
            color: Colors.white,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/pinterest.png', width: 96, height: 96),
                  const SizedBox(height: 60),
                  const SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator.adaptive(
                      strokeWidth: 2,
                      backgroundColor: Color(0xFFE60023),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      // 3. MaterialApp comes NEXT (It creates the ScaffoldMessenger)
      child: MaterialApp.router(
        title: 'Pinterest Clone',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE60023),
            primary: const Color(0xFFE60023),
          ),
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
            titleTextStyle: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        routerConfig: goRouter,

        // 4. THE FIX: Place ErrorListener INSIDE the builder
        // This ensures it has access to the ScaffoldMessenger provided by MaterialApp
        builder: (context, child) {
          return ClerkErrorListener(
            child: child!,
          );
        },
      ),
    );
  }
}
