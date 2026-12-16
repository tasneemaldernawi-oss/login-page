import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final auth = FirebaseAuth.instance;
 //create an account (signup)
  Future<void> signUp(String email, String password) async {
  await auth.createUserWithEmailAndPassword(
    email: email, 
    password: password,
    );
  }

  //login
  Future<void> signIn(String email, String password) async {
    await auth.signInWithEmailAndPassword(
      email: email, 
      password: password,
      );
  }

  //reset password
  Future<void> resetPassword(String email) async {
    await auth.sendPasswordResetEmail(email: email);
  }

  //logout
  Future<void> signOut() async {
    await auth.signOut();
  }
}