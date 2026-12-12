import 'dart:async';
import 'package:flutter/material.dart';
import 'main_nav_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 6), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainNavPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo_gabinsweetie.png',
                width: 170,
                height: 170,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.icecream_rounded,
                  size: 110,
                  color: Color(0xFFE96A8D),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Gabin Sweetie',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B4B2A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Renyah Gabinnya, Lumer Es Krimnya!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFFE96A8D),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),
              const CircularProgressIndicator(
                color: Color(0xFFE96A8D),
              ),
            ],
          ),
        ),
      ),
    );
  }
}