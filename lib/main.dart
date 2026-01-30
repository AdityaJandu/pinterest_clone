import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    // Load Environment variables
    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      debugPrint(
          "⚠️ Warning: .env file not found. Clerk Key might be missing.");
    }

    runApp(
      const ProviderScope(
        child: PinterestCloneApp(),
      ),
    );
  }, (error, stack) {
    debugPrint("🔴 ROOT ERROR: $error");
  });
}
