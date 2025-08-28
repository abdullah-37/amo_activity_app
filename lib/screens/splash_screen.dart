import 'package:flutter/material.dart';
import 'dart:async';
import 'onboarding_screen.dart'; // make sure this file exists

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const onBoarding(), // class name should start with capital
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FFF6),
      body: Stack(
        children: [
          // Background or logo
          Center(
            child: Image.asset(
              "assets/images/logo.png",
              height: 250,
              width: 250,
              fit: BoxFit.contain,
            ),
          ),

          // Text at bottom
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Text(
              'TRANSFORM YOUR LIFE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF093F004D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}