import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:janus/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;

  User? get user => _user;

  AuthProvider() {
    _authService.authStateChanges.listen((user) {
      _user = user;
      notifyListeners(); // Triggers UI rebuild
    });
  }

  Future<void> signUp(String email, String password) async {
    await _authService.signUp(email, password);
  }

  Future<void> login(String email, String password) async {
    await _authService.login(email, password);
  }

  Future<void>googleSignIn() async {
    await _authService.signInWithGoogle();
  }

  Future<void> logout() async {
    await _authService.logout();
  }
  
}
