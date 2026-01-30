import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import '../widgets/collage_header.dart'; // Reuse the header for consistency

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Reuse Header
            const CollageHeader(),

            const SizedBox(height: 20),

            // 2. Logo
            Image.asset(
              'assets/pinterest.png',
              height: 32,
              width: 32,
            ),
            const SizedBox(height: 16),

            // 3. Clerk Form
            // Note: Users can toggle between Sign In/Up inside the widget,
            // but having this separate screen allows deep linking to /signup
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: ClerkAuthentication(),
            ),

            const SizedBox(height: 40),

            // 4. Legal Text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "By continuing, you agree to Pinterest's Terms of Service and acknowledge that you've read our Privacy Policy.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 11),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
