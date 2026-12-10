import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C6034),
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 150,
          // logo.png bhetayena bhane yo icon dekhauchha
          errorBuilder: (context, error, stackTrace) => const Icon(
            Icons.home_work,
            size: 120,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}