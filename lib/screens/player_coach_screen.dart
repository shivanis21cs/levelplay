import 'package:flutter/material.dart';
import 'sign_in_screen.dart';

class PlayerCoachScreen extends StatefulWidget {
  const PlayerCoachScreen({super.key});

  @override
  State<PlayerCoachScreen> createState() => _PlayerCoachScreenState();
}

class _PlayerCoachScreenState extends State<PlayerCoachScreen> {
  String? _selectedRole; // 'player' or 'coach'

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
          // 🔹 BIG LOGO
          Positioned(
            left: (84 / baseWidth) * w,
            top: (140 / baseHeight) * h,
            child: Image.asset(
              'assets/images/biglogo.png',
              width: (195 / baseWidth) * w,
              height: (184.23 / baseHeight) * h,
            ),
          ),

          // 🔹 TITLE
          Positioned(
            left: (98 / baseWidth) * w,
            top: (350 / baseHeight) * h,
            child: Text(
              'Create Account',
              style: TextStyle(
                fontFamily: 'Aleo',
                fontWeight: FontWeight.w800,
                fontSize: (24 / baseWidth) * w,
                color: const Color(0xFF1E90FF),
              ),
            ),
          ),

          // 🔹 PLAYER IMAGE
          _RoleImage(
            left: 30,
            top: 510,
            width: 154,
            height: 131,
            imagePath: 'assets/images/player.png',
            isSelected: _selectedRole == 'player',
            onTap: () {
              setState(() {
                _selectedRole = 'player';
              });
            },

          ),

          // 🔹 COACH IMAGE
          _RoleImage(
            left: 220,
            top: 556.44,
            width: 110.45,
            height: 74.64,
            imagePath: 'assets/images/coach.png',
            isSelected: _selectedRole == 'coach',
            onTap: () {
              setState(() {
                _selectedRole = 'coach';
              });
            },

          ),

          // 🔹 PLAYER TEXT
          _RoleText(
            left: 70,
            top: 640,
            text: 'Player',
            isSelected: _selectedRole == 'player',
          ),

          // 🔹 COACH TEXT
          _RoleText(
            left: 235,
            top: 640,
            text: 'Coach',
            isSelected: _selectedRole == 'coach',
          ),

          // 🔹 CONTINUE BUTTON
          Positioned(
            left: (110 / baseWidth) * w,
            top: (713 / baseHeight) * h,
            child: _ContinueButton(
              width: (160 / baseWidth) * w,
              height: (50 / baseHeight) * h,
              onTap: () {
                if (_selectedRole == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Select your role'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SignInScreen(),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

//////////////// ROLE IMAGE //////////////////

class _RoleImage extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final double height;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;
  final bool borderOnly;
  final Color? shadowColor;

  const _RoleImage({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
    this.borderOnly = false,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Positioned(
      left: (left / baseWidth) * w,
      top: (top / baseHeight) * h,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: (width / baseWidth) * w,
          height: (height / baseHeight) * h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(color: const Color(0xFF1E90FF), width: 2)
                : borderOnly
                ? Border.all(color: Colors.white, width: 2)
                : null,
            boxShadow: shadowColor != null
                ? [
              BoxShadow(
                color: shadowColor!,
                blurRadius: 4,
                offset: const Offset(2, 2),
              ),
            ]
                : [],
          ),
          child: Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

//////////////// ROLE TEXT //////////////////

class _RoleText extends StatelessWidget {
  final double left;
  final double top;
  final String text;
  final bool isSelected;

  const _RoleText({
    required this.left,
    required this.top,
    required this.text,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    const baseWidth = 375.0;

    return Positioned(
      left: (left / baseWidth) * w,
      top: (top / 812) * MediaQuery.of(context).size.height,
      child: ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: isSelected
              ? [const Color(0xFF1E90FF), const Color(0xFF1E90FF)]
              : [const Color(0xFF008CF1), Colors.white],
        ).createShader(bounds),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Aleo',
            fontWeight: FontWeight.w800,
            fontSize: (24 / baseWidth) * w,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

//////////////// CONTINUE BUTTON //////////////////

class _ContinueButton extends StatelessWidget {
  final double width;
  final double height;
  final VoidCallback onTap;

  const _ContinueButton({
    required this.width,
    required this.height,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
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
          boxShadow: [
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
          child: const Center(
            child: Text(
              'Continue',
              style: TextStyle(
                fontFamily: 'Aleo',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
