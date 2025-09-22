import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:janus/firebase_options.dart';
import 'package:janus/providers/auth_provider.dart';
import 'package:janus/services/auth_gate.dart';
import 'package:janus/core/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'providers/main_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MainProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 60-30-10 Color Rule Implementation
    final primaryColor = isDarkMode ? Colors.white : Colors.black; // 60%
    final secondaryColor =
        isDarkMode ? Colors.grey[850]! : Colors.grey[300]!; // 30%
    final accentColor =
        isDarkMode ? Colors.grey[700]! : Colors.grey[600]!; // 10%
    return Consumer<AuthProvider>(
      builder: (context, object, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'OpenPoll',
          theme: isDarkMode
              ? AppTheme.darkTheme(primaryColor, accentColor)
              : AppTheme.lightTheme(primaryColor, accentColor),
          home: AuthGate(
            isDarkMode: isDarkMode,
            toggleTheme: toggleTheme,
            primaryColor: primaryColor,
            secondaryColor: secondaryColor,
            accentColor: accentColor,
          ),
        );
      },
    );
  }
}
