import 'package:flutter/material.dart';

class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const items = [
    {'label': 'Past', 'icon': 'assets/images/pastsession.png'},
    {'label': 'New', 'icon': 'assets/images/newsession.png'},
    {'label': 'Home', 'icon': 'assets/images/home.png'},
    {'label': 'Learn', 'icon': 'assets/images/learn.png'},
    {'label': 'Notify', 'icon': 'assets/images/notify.png'},
  ];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return SafeArea(
      child: SizedBox(
        height: h * 0.16,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 🔹 NAV BAR BOXES
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: h * 0.12,
                padding:
                const EdgeInsets.symmetric(horizontal: 1, vertical: 13),
                color: Colors.black,
                child: Row(
                  children: List.generate(items.length, (index) {
                    return Expanded(
                      child: _NavItem(
                        label: items[index]['label']!,
                        iconPath: items[index]['icon']!,
                        isActive: index == currentIndex,
                        onTap: () => onTap(index),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // 🔴 RED HALF-OVERLAP CIRCLE (LOGIN BUTTON STYLE)
            AnimatedAlign(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,
              alignment: Alignment(_xForIndex(currentIndex), -1.15),
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 450),
                tween: Tween(begin: 0.85, end: 1.0),
                curve: Curves.elasticOut,
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Container(
                  width: 68, // outer (stroke)
                  height: 104,
                  padding: const EdgeInsets.all(3), // stroke thickness
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF1E90FF),
                        Color(0x001E90FF),
                      ],
                    ),
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF730909),
                    ),
                    child: Center(
                      child: Image.asset(
                        items[currentIndex]['icon']!,
                        width: 48,
                        height: 68,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 📍 PERFECT CENTER PER TAB
  double _xForIndex(int index) {
    const total = 5;
    return -1 + (2 / (total - 1)) * index;
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final String iconPath;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.iconPath,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF007BFF),
              Color(0x00007BFF),
            ],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFF007BFF),
              blurRadius: 6.3,
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF007BFF)
                : const Color(0xFF04121F),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                iconPath,
                width: 38,
                height: 30,
                color: Colors.white,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight:
                  isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
