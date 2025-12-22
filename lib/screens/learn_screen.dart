import 'package:flutter/material.dart';
import 'setting_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: SizedBox(
          height: h,
          child: Stack(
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
                  'Ready To Level Up Today?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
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

              // 🔹 SUB HEADING
              Positioned(
                left: (102 / baseWidth) * w,
                top: (212 / baseHeight) * h,
                child: const Text(
                  'Your Learning Path',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 🔹 CARD 1
              _learnCard(
                context,
                top: 265,
                icon: 'assets/images/learn1.png',
                title: 'Comparision',
                desc:
                'Master the art of analyzing different concepts side by side',
              ),

              // 🔹 CARD 2
              _learnCard(
                context,
                top: 410,
                icon: 'assets/images/learnai.png',
                title: 'AI Generated Feedback',
                desc: 'Get personalized insights powered by advanced AI',
              ),

              // 🔹 CARD 3
              _learnCard(
                context,
                top: 555,
                icon: 'assets/images/learnvideo.png',
                title: 'Video',
                desc: 'Learn through video',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 LEARN CARD WIDGET
  static Widget _learnCard(
      BuildContext context, {
        required double top,
        required String icon,
        required String title,
        required String desc,
      }) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Positioned(
      left: (31 / baseWidth) * w,
      top: (top / baseHeight) * h,
      child: Container(
        width: (325 / baseWidth) * w,
        height: (110 / baseHeight) * h,
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/learnframe.png'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // ICON
            Positioned(
              left: (20 / baseWidth) * w,
              top: (23 / baseHeight) * h,
              child: Image.asset(
                icon,
                width: (64 / baseWidth) * w,
                height: (64 / baseHeight) * h,
              ),
            ),

            // TITLE
            Positioned(
              left: (110 / baseWidth) * w,
              top: (14 / baseHeight) * h,
              child: SizedBox(
                width: (189 / baseWidth) * w,
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // DESCRIPTION
            Positioned(
              left: (110 / baseWidth) * w,
              top: (55 / baseHeight) * h,
              child: SizedBox(
                width: (189 / baseWidth) * w,
                child: Text(
                  desc,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
