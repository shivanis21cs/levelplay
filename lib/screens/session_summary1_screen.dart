import 'package:flutter/material.dart';
import 'setting_screen.dart';

class SessionSummary1Screen extends StatelessWidget {
  const SessionSummary1Screen({super.key});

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
          // 🔹 BACKGROUND IMAGE (learnbg)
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

          // 🔹 BACK ARROW
          Positioned(
            left: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF1E90FF),
                size: 26,
              ),
            ),
          ),

          // 🔹 HEADING
          Positioned(
            left: (57 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: const Text(
              'Session Summary',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔹 SETTINGS ICON
          Positioned(
            right: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              },
              child: const Icon(
                Icons.settings,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),

          // 🔹 SESSION BOX IMAGE
          Positioned(
            left: (13 / baseWidth) * w,
            top: (139 / baseHeight) * h,
            child: Image.asset(
              'assets/images/sessionbox.png',
              width: (363 / baseWidth) * w,
              height: (81 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 SESSION LINE IMAGE
          Positioned(
            left: (45 / baseWidth) * w,
            top: (267 / baseHeight) * h,
            child: Image.asset(
              'assets/images/sessionline.png',
              width: (300 / baseWidth) * w,
              height: (400 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
