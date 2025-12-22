import 'package:flutter/material.dart';
import 'setting_screen.dart';

class NotifyScreen extends StatelessWidget {
  const NotifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseW = 375.0;
    const baseH = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: SizedBox(
          height: h,
          child: Stack(
            children: [
              // 🔹 BACKGROUND
              Positioned(
                left: (17 / baseW) * w,
                top: (45.35 / baseH) * h,
                child: Image.asset(
                  'assets/images/learnbg.png',
                  width: (332.04 / baseW) * w,
                  height: (373.53 / baseH) * h,
                  fit: BoxFit.cover,
                ),
              ),

              // 🔹 BACK ARROW
              Positioned(
                left: (20 / baseW) * w,
                top: (78 / baseH) * h,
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
                left: (57 / baseW) * w,
                top: (78 / baseH) * h,
                child: const Text(
                  'Notifications',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 🔹 SETTINGS ICON
              Positioned(
                right: (20 / baseW) * w,
                top: (78 / baseH) * h,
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

              // 🔹 SEARCH BAR
              Positioned(
                left: (17 / baseW) * w,
                top: (137 / baseH) * h,
                child: Container(
                  width: (355 / baseW) * w,
                  height: (40 / baseH) * h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: const [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Text(
                        'Search',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

              // 🔹 NOTIFICATION 1
              _notificationCard(
                w,
                h,
                baseW,
                baseH,
                top: 265,
                letter: 'J',
                name: 'John (Coach)',
                time: '30 minutes ago',
              ),

              // 🔹 NOTIFICATION 2
              _notificationCard(
                w,
                h,
                baseW,
                baseH,
                top: 410,
                letter: 'A',
                name: 'Abi (Teammate)',
                time: '1 hour ago',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 NOTIFICATION CARD WIDGET
  Widget _notificationCard(
      double w,
      double h,
      double baseW,
      double baseH, {
        required double top,
        required String letter,
        required String name,
        required String time,
      }) {
    return Positioned(
      left: (31 / baseW) * w,
      top: (top / baseH) * h,
      child: Container(
        width: (325 / baseW) * w,
        height: (110 / baseH) * h,
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/learnframe.png'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // 🔹 LETTER CIRCLE
            Positioned(
              left: (18 / baseW) * w,
              top: (28 / baseH) * h,
              child: Container(
                width: (60 / baseW) * w,
                height: (60 / baseH) * h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE2F163),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.5),
                      blurRadius: 10,
                      offset: Offset(5, 5),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  letter,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),

            // 🔹 NAME
            Positioned(
              left: (110 / baseW) * w,
              top: (13 / baseH) * h,
              child: Text(
                name,
                style: const TextStyle(
                  color: Color(0xFF007BFF),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // 🔹 MESSAGE
            Positioned(
              left: (110 / baseW) * w,
              top: (51 / baseH) * h,
              child: const Text(
                'Great job with your bowling today!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),

            // 🔹 TIME
            Positioned(
              left: (110 / baseW) * w,
              top: (84 / baseH) * h,
              child: Text(
                time,
                style: const TextStyle(
                  color: Colors.white,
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
