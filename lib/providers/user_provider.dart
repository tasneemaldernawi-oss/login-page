import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProvider extends ChangeNotifier {
  User? _user = FirebaseAuth.instance.currentUser;

  User? get user => _user;

  String get userEmail => _user?.email ?? '';

  UserProvider() {
    //firebase calls this on every login and logout
    FirebaseAuth.instance.authStateChanges().listen((newUser) {
      _user = newUser;
      notifyListeners();
    });
  }
}
