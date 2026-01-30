abstract class AuthRepository {
  /// Signs in with Email and Password
  Future<void> signInWithEmail(String email, String password);

  /// Signs out
  Future<void> signOut();

  /// Checks if authenticated
  Future<bool> get isSignedIn;
}
