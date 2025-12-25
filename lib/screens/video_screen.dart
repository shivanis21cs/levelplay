import 'package:flutter/material.dart';
import 'setting_screen.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({super.key});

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
          Positioned(
            left: (17 / baseWidth) * w,
            top: (45.35 / baseHeight) * h,
            child: Image.asset(
              'assets/images/learnbg.png',
              width: (332.04 / baseWidth) * w,
              height: (373.53 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            left: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back,
                  color: Color(0xFF1E90FF), size: 26),
            ),
          ),

          Positioned(
            left: (60 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: const Text(
              'Video',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Positioned(
            right: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: const Icon(Icons.settings,
                color: Colors.white, size: 26),
          ),
        ],
      ),
    );
  }
}
