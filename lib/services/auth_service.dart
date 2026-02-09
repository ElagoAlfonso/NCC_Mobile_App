
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/admin_user.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  AdminUser? _user;

  AdminUser? get user => _user;
  bool get isAuthenticated => _user != null;

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      _user = user != null ? AdminUser.fromFirebase(user) : null;
      notifyListeners();
    });
  }

  Future<bool> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
