import 'package:flutter/material.dart';
import 'splash_screen2.dart';

class SplashScreen1 extends StatelessWidget {
  const SplashScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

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
        child: Stack(
          children: [
            Positioned(
              left: (90 / baseWidth) * w,
              top: (320 / baseHeight) * h,
              child: Image.asset(
                'assets/images/logo.png',
                width: (170.37 / baseWidth) * w,
                height: (164 / baseHeight) * h,
              ),
            ),
          ],
        ),
      ),
    );

  }
}
