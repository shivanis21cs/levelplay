import 'package:flutter/material.dart';
import 'setting_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 374.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🔹 BACKGROUND IMAGE
          Positioned(
            left: (17 / baseWidth) * w,
            top: (66 / baseHeight) * h,
            child: Image.asset(
              'assets/images/learnbg.png',
              width: (332.04 / baseWidth) * w,
              height: (373.54 / baseHeight) * h,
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
              'My Profile',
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

          // 🔹 FACE IMAGE
          Positioned(
            left: (33 / baseWidth) * w,
            top: (155 / baseHeight) * h,
            child: Image.asset(
              'assets/images/face.png',
              width: (125 / baseWidth) * w,
              height: (120 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 NAME
          Positioned(
            left: (190 / baseWidth) * w,
            top: (202 / baseHeight) * h,
            child: const Text(
              'Ashwin R',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔹 INFO BOX
          Positioned(
            left: (10 / baseWidth) * w,
            top: (330 / baseHeight) * h,
            child: Container(
              width: (353 / baseWidth) * w,
              height: (135 / baseHeight) * h,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/box.png'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  _InfoRow(
                    icon: Icons.sports_cricket,
                    text: 'Right hand off spin',
                  ),
                  SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.location_on,
                    text: 'Chennai',
                  ),
                  SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.calendar_today,
                    text: 'Since 15th June, 2025',
                  ),
                ],
              ),
            ),
          ),

          // 🔹 NEW IMAGE: home1
          Positioned(
            left: (3 / baseWidth) * w,
            top: (500 / baseHeight) * h,
            child: Image.asset(
              'assets/images/home1.png',
              width: (360 / baseWidth) * w,
              height: (168 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 INFO ROW
  Widget _infoRow({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF1E90FF), size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// 🔹 INFO ROW WIDGET
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF1E90FF), size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
