import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final auth = FirebaseAuth.instance;

  //create an account (signup) and save the user's name in it
  Future<void> signUp(String name, String email, String password) async {
    final result = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    //saves the user's name in the firebase user object
    await result.user?.updateDisplayName(name);
  }

  //login
  Future<void> signIn(String email, String password) async {
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  //reset password
  Future<void> resetPassword(String email) async {
    await auth.sendPasswordResetEmail(email: email);
  }

  //logout
  Future<void> signOut() async {
    await auth.signOut();
  }

  //logiin with google web

  Future<void> signInWithGoogle() async {
    //tells firebase wa want to talk with google
    await auth.signInWithPopup(GoogleAuthProvider());
  }

  //turns a firebase error code into a key from our translation files
  static String errorKey(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'auth.wrong_credentials';
      case 'email-already-in-use':
        return 'auth.email_in_use';
      case 'weak-password':
        return 'auth.weak_password';
      case 'invalid-email':
        return 'auth.invalid_email';
      case 'too-many-requests':
        return 'auth.too_many_requests';
      case 'network-request-failed':
        return 'errors.no_internet';
      default:
        return 'errors.unknown';
    }
  }
}
