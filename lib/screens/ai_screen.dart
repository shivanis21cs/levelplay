import 'package:flutter/material.dart';
import 'learn_screen.dart';

class AiScreen extends StatelessWidget {
  const AiScreen({super.key});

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
              'AI',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // 🔹 SKIP BUTTON
          Positioned(
            left: (310 / baseWidth) * w,
            top: (84 / baseHeight) * h,
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LearnScreen()),
                );
              },
              child: const SizedBox(
                width: 53,
                height: 24,
                child: Text(
                  'Skip >',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
