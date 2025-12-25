import 'package:flutter/material.dart';
import 'learn_screen.dart';
import '../widgets/bottom_navbar.dart';


class ComparisonScreen extends StatefulWidget {
  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  int currentIndex = 3; // ✅ Learn tab active

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,

      // ✅ NAVBAR ADDED (ONLY CHANGE)
      bottomNavigationBar: BottomNavbar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
      ),

      body: Stack(
        children: [
          // 🔹 BACKGROUND IMAGE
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
            left: (60 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: const Text(
              'Comparison',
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

          // 🔹 TITLE
          Positioned(
            left: (33 / baseWidth) * w,
            top: (148 / baseHeight) * h,
            child: const Text(
              'Compare with Previous Session',
              style: TextStyle(
                color: Color(0xFF007BFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔹 LINES
          Positioned(
            left: (45 / baseWidth) * w,
            top: (370 / baseHeight) * h,
            child: Container(
              width: (300 / baseWidth) * w,
              height: 1,
              color: const Color(0xFF007BFF),
            ),
          ),
          Positioned(
            left: (45 / baseWidth) * w,
            top: (530 / baseHeight) * h,
            child: Container(
              width: (300 / baseWidth) * w,
              height: 1,
              color: const Color(0xFF007BFF),
            ),
          ),
          Positioned(
            left: (190 / baseWidth) * w,
            top: (230 / baseHeight) * h,
            child: Container(
              width: 1,
              height: (450 / baseHeight) * h,
              color: const Color(0xFF007BFF),
            ),
          ),

          // 🔹 STATS BOXES
          _statBox(w, h, baseWidth, baseHeight, 35, 245),
          _statBox(w, h, baseWidth, baseHeight, 222, 245),
          _statBox(w, h, baseWidth, baseHeight, 35, 400),
          _statBox(w, h, baseWidth, baseHeight, 216, 400),
          _statBox(w, h, baseWidth, baseHeight, 35, 550),
          _statBox(w, h, baseWidth, baseHeight, 216, 550),
        ],
      ),
    );
  }

  // 🔹 STATS CONTAINER (UNCHANGED)
  Widget _statBox(
      double w,
      double h,
      double bw,
      double bh,
      double x,
      double y,
      ) {
    return Positioned(
      left: (x / bw) * w,
      top: (y / bh) * h,
      child: SizedBox(
        width: (136 / bw) * w,
        height: (110 / bh) * h,
        child: Stack(
          children: const [
            Positioned(
              left: 0,
              top: 0,
              child: Text(
                'Swing',
                style: TextStyle(
                  color: Color(0xFF007BFF),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 34,
              child: Text(
                'Highest',
                style: TextStyle(
                  color: Color(0xFF7C7F8B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 60,
              child: Text(
                'Average',
                style: TextStyle(
                  color: Color(0xFF7C7F8B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 86,
              child: Text(
                'Lowest',
                style: TextStyle(
                  color: Color(0xFF7C7F8B),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 113,
              top: 34,
              child: Text(
                '2.2',
                style: TextStyle(
                  color: Color(0xFF007BFF),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 113,
              top: 60,
              child: Text(
                '2.2',
                style: TextStyle(
                  color: Color(0xFF007BFF),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 113,
              top: 86,
              child: Text(
                '2.2',
                style: TextStyle(
                  color: Color(0xFF007BFF),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
