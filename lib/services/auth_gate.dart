import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:janus/screens/admin/admin_dashboard.dart';
import 'package:janus/screens/login.dart';

class AuthGate extends StatelessWidget {
  final Color accentColor;
  final bool isDarkMode;
  final Color primaryColor;
  final Color secondaryColor;
  void Function() toggleTheme;

  AuthGate(
      {super.key,
      required this.accentColor,
      required this.isDarkMode,
      required this.primaryColor,
      required this.secondaryColor,
      required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), // Listens to user state
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text("Something went wrong")),
          );
        }

        // If user is signed in, go to dashboard
        if (!snapshot.hasData) {
          return AdminDashboard(
              accentColor: accentColor,
              isDarkMode: isDarkMode,
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
              toggleTheme: toggleTheme); // Authenticated user's page
        }

        // If user is not signed in, go to login
        return Login(); // Your custom login page
      },
    );
  }
}
