import 'package:flutter/material.dart';
import 'pages/splash_screen_page.dart';

void main() {
  runApp(const GabinSweetieApp());
}

class GabinSweetieApp extends StatelessWidget {
  const GabinSweetieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gabin Sweetie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE96A8D),
          primary: const Color(0xFFE96A8D),
          secondary: const Color(0xFF7B4B2A),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreenPage(),
    );
  }
}