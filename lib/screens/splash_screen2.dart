import 'dart:async';
import 'package:flutter/material.dart';
import 'log_in_screen.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Logo
          Positioned(
            left: (7 / baseWidth) * w,
            top: (372 / baseHeight) * h,
            child: Image.asset(
              'assets/images/logo.png',
              width: (126 / baseWidth) * w,
              height: (126 / baseHeight) * h,
            ),
          ),

          // App Name
          Positioned(
            left: (142 / baseWidth) * w,
            top: (402 / baseHeight) * h,
            child: SizedBox(
              width: (230.73 / baseWidth) * w,
              height: (69.11 / baseHeight) * h,
              child:Text(
                'LevelPlay',
                style: TextStyle(
                  fontFamily: 'Aleo',
                  fontWeight: FontWeight.bold,
                  fontSize: (48 / baseWidth) * w,
                  height: 1.4,
                  letterSpacing: -0.48,
                  color: const Color(0xFF1E90FF),
                ),
              ),

            ),
          ),
        ],
      ),
    );
  }
}
