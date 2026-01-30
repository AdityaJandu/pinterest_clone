import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repositories/auth_repository.dart';

class ClerkAuthRepository implements AuthRepository {
  static const String _authKey = 'is_logged_in';

  @override
  Future<void> signInWithEmail(String email, String password) async {
    // 1. Simulate Network Delay (1.5 seconds)
    await Future.delayed(const Duration(milliseconds: 1500));

    // 2. Validate Mock Credentials
    // You can use this to test "Error State" too!
    if (email.contains('error')) {
      throw Exception('User not found');
    }

    // 3. Save "Logged In" state to disk
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_authKey, true);
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_authKey, false);
  }

  @override
  Future<bool> get isSignedIn async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_authKey) ?? false;
  }
}
