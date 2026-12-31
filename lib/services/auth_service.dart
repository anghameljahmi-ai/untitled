import 'package:firebase_auth/firebase_auth.dart';
class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
// Register
  Future<UserCredential> register(
      String email,
      String password,
      ) async {
    return await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
// Login
  Future<UserCredential> login(
      String email,
      String password,
      ) async {
    return await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

// Logout
  Future<void> logout() async {
    await auth.signOut();
  }

  Stream<User?> get authStateChanges {
    return auth.authStateChanges();
  }
}
