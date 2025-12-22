import 'package:flutter/material.dart';
import 'user_login_screen.dart';
import 'player_coach_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
          // 🔹 Big Logo Image
          Positioned(
            left: (84 / baseWidth) * w,
            top: (156 / baseHeight) * h,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/biglogo.png',
                width: (195 / baseWidth) * w,
                height: (184.23 / baseHeight) * h,
              ),
            ),
          ),

          // 🔹 Gradient Text
          Positioned(
            left: (86 / baseWidth) * w,
            top: (350 / baseHeight) * h,
            child: SizedBox(
              width: (234.73 / baseWidth) * w,
              height: (75.96 / baseHeight) * h,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color(0xFF1E90FF),
                    Color(0x7D6D42FD),
                  ],
                ).createShader(bounds),
                child: Text(
                  'LevelPlay',
                  style: TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.bold,
                    fontSize: (48 / baseWidth) * w,
                    height: 1.4,
                    letterSpacing: -0.48,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ),
          ),

          // 🔹 LOGIN BUTTON
          Positioned(
            left: (93 / baseWidth) * w,
            top: (590 / baseHeight) * h,
            child: _AnimatedButton(
              width: (180 / baseWidth) * w,
              height: (57 / baseHeight) * h,
              text: 'Log In',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UserLoginScreen(),
                  ),
                );
              },
            ),
          ),

          // 🔹 SIGN IN BUTTON
          Positioned(
            left: (93 / baseWidth) * w,
            top: (680 / baseHeight) * h,
            child: _AnimatedButton(
              width: (180 / baseWidth) * w,
              height: (57 / baseHeight) * h,
              text: 'Sign In',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PlayerCoachScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

///////////////////// ANIMATED BUTTON /////////////////////

class _AnimatedButton extends StatefulWidget {
  final double width;
  final double height;
  final String text;
  final VoidCallback onTap;

  const _AnimatedButton({
    required this.width,
    required this.height,
    required this.text,
    required this.onTap,
  });

  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton> {
  bool _pressed = false;

  Future<void> _handleTap() async {
    setState(() => _pressed = true);

    // short blink effect
    await Future.delayed(const Duration(milliseconds: 120));

    setState(() => _pressed = false);

    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: AnimatedOpacity(
          opacity: _pressed ? 0.7 : 1.0,
          duration: const Duration(milliseconds: 120),
          child: Container(
            width: widget.width,
            height: widget.height,
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(38),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1E90FF),
                  Color(0x001E90FF),
                ],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x661E90FF),
                  blurRadius: 19,
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF010102),
                borderRadius: BorderRadius.circular(37),
              ),
              child: Center(
                child: Text(
                  widget.text,
                  style: const TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
