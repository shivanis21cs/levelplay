import 'dart:math';
import 'package:flutter/material.dart';
import 'splash_screen2.dart';

class SplashScreen1 extends StatefulWidget {
  const SplashScreen1({super.key});

  @override
  State<SplashScreen1> createState() => _SplashScreen1State();
}

class _SplashScreen1State extends State<SplashScreen1>
    with TickerProviderStateMixin {
  late AnimationController arcController;
  late AnimationController dotController;

  @override
  void initState() {
    super.initState();

    arcController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat();

    dotController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
  }

  @override
  void dispose() {
    arcController.dispose();
    dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SplashScreen2()),
          );
        },
        child: Center(
          child: SizedBox(
            width: 390,
            height: 844,
            child: AnimatedBuilder(
              animation: Listenable.merge([arcController, dotController]),
              builder: (_, __) {
                return CustomPaint(
                  painter: SplashPainter(
                    arcValue: arcController.value,
                    dotValue: dotController.value,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class SplashPainter extends CustomPainter {
  final double arcValue;
  final double dotValue;

  SplashPainter({required this.arcValue, required this.dotValue});

  final blue = const Color(0xFF007BFF);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = blue;

    // ------------------ BASIC SHAPES ------------------

    // 1️⃣ Center blue circle
    canvas.drawOval(
      Rect.fromLTWH(186, 326, 30, 29),
      paint,
    );

    // Helper for rotated rectangles
    void drawRotatedRect(
        double x, double y, double w, double h, double angle) {
      canvas.save();
      canvas.translate(x + w / 2, y + h / 2);
      canvas.rotate(angle * pi / 180);
      canvas.translate(-w / 2, -h / 2);
      canvas.drawRect(Rect.fromLTWH(0, 0, w, h), paint);
      canvas.restore();
    }

    // 2–12 rectangles
    drawRotatedRect(178, 315, 40.3, 2.95, 10.97);
    drawRotatedRect(215.6, 314, 42.26, 2.93, 101.46);
    drawRotatedRect(185, 353.98, 42.14, 3.98, 10.97);
    drawRotatedRect(193, 309, 5.15, 0.4, 10.75);
    drawRotatedRect(203, 361, 5.15, 10.4, 10.75);
    drawRotatedRect(223, 313, 11.95, 2.33, 31.28);
    drawRotatedRect(230, 332, 11.95, 2.33, 10.56);
    drawRotatedRect(229, 349, 11.95, 2.33, -9.08);
    drawRotatedRect(171, 337.67, 11.95, 2.33, 11.23);
    drawRotatedRect(172, 343, 11.95, 2.33, 1.23);
    drawRotatedRect(173, 349, 11.95, 2.33, 11.23);

    // ------------------ LOADER ARC (CLIPPED) ------------------

    final outerRect = Rect.fromLTWH(133, 273, 136, 136);

    canvas.save();

// ✅ CORRECT OVAL CLIP
    final clipPath = Path()..addOval(outerRect);
    canvas.clipPath(clipPath);

    final arcPaint = Paint()
      ..color = blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      outerRect,
      -pi / 2 + arcValue * 2 * pi,
      pi * 1.2,
      false,
      arcPaint,
    );

    canvas.restore();

    // ------------------ INNER ARC SHAPE ------------------

    final innerPaint = Paint()
      ..color = blue.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    canvas.drawArc(
      Rect.fromLTWH(151, 288, 96, 105),
      -1.87,
      1.4,
      false,
      innerPaint,
    );

    // ------------------ BLINKING DOTS ------------------

    final dotPositions = [
      Offset(261.97, 317.82),
      Offset(259.69, 311.74),
      Offset(257, 306),
      Offset(253, 300),
      Offset(250, 296),
      Offset(246, 291),
      Offset(241, 287),
      Offset(236, 283),
      Offset(231, 280),
      Offset(225, 277),
      Offset(220, 275),
      Offset(214, 273),
      Offset(207, 272),
      Offset(201, 272),
      Offset(195, 272),
    ];

    for (int i = 0; i < dotPositions.length; i++) {
      final activeIndex = (dotValue * dotPositions.length).floor();
      final isActive = i == activeIndex;

      final dotPaint = Paint()
        ..color = isActive ? Colors.white : Colors.blueAccent.withOpacity(0.3);

      canvas.drawCircle(dotPositions[i], 2.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
