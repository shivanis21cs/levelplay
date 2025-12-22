import 'package:flutter/material.dart';
import 'setting_screen.dart';
import 'session_summary1_screen.dart'; // ✅ ADD THIS

class PastSessionScreen extends StatefulWidget {
  const PastSessionScreen({super.key});

  @override
  State<PastSessionScreen> createState() => _PastSessionScreenState();
}

class _PastSessionScreenState extends State<PastSessionScreen> {
  int selectedButton = 0;

  final List<String> filters = [
    'All',
    'Spin',
    'Speed',
    'Yorker',
    'Revs',
    'Drift',
  ];

  final Map<String, String> sessionMap = {
    'Spin': 'Spin Training',
    'Speed': 'Speed Training',
    'Yorker': 'Yorker Training',
    'Revs': 'Revs Training',
    'Drift': 'Drift Training',
  };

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

          // 🔹 SEARCH BAR
          Positioned(
            left: (17 / baseWidth) * w,
            top: (137 / baseHeight) * h,
            child: Container(
              width: (355 / baseWidth) * w,
              height: (40 / baseHeight) * h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Text(
                    'Search',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          // 🔹 FILTER BUTTONS
          Positioned(
            left: (3 / baseWidth) * w,
            top: (199 / baseHeight) * h,
            child: SizedBox(
              width: w - 6,
              height: (40 / baseHeight) * h,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(filters.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedButton = index);
                      },
                      child: _filterButton(
                        isActive: selectedButton == index,
                        text: filters[index],
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),

          // 🔹 SESSION BOXES (WITH NAVIGATION)
          if (filters[selectedButton] == 'All') ...[
            _pastFrame(w, h, baseWidth, baseHeight, 300, 'Yorker Training'),
            _pastFrame(w, h, baseWidth, baseHeight, 420, 'Spin Training'),
            _pastFrame(w, h, baseWidth, baseHeight, 540, 'Drift Training'),
          ] else ...[
            _pastFrame(
              w,
              h,
              baseWidth,
              baseHeight,
              300,
              sessionMap[filters[selectedButton]]!,
            ),
          ],
        ],
      ),
    );
  }

  // 🔹 FILTER BUTTON
  Widget _filterButton({required bool isActive, required String text}) {
    return Container(
      width: 55,
      height: 35,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF007BFF),
            Color(0x00007BFF),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF007BFF) : Colors.black,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 SESSION FRAME (CLICKABLE)
  Widget _pastFrame(
      double w,
      double h,
      double bw,
      double bh,
      double top,
      String title,
      ) {
    return Positioned(
      left: (25 / bw) * w,
      top: (top / bh) * h,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SessionSummary1Screen(),
            ),
          );
        },
        child: Container(
          width: (321 / bw) * w,
          height: (101 / bh) * h,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/pastframe.png'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: (31 / bh) * h,
                decoration: BoxDecoration(
                  color: const Color(0x33929292),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _IconText(Icons.calendar_today, 'Date'),
                    _IconText(Icons.access_time, '16:30'),
                    _IconText(Icons.alarm, '45 minutes'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 ICON + TEXT
class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconText(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
