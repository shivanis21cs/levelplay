import 'package:flutter/material.dart';

import 'login_forgotpassword_screen.dart';
import 'main_screen.dart';

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  bool _obscurePassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // ✅ ADDED: allowed users
  final Map<String, String> _allowedUsers = {
    'raja@thynkloop.com': 'levelplay',
    'shivani@thynkloop.com': 'levelplay',
  };

  // ✅ ADDED: validation function
  bool _isLoginValid() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      return false;
    }

    return _allowedUsers[email] == password;
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: keyboardHeight),
        child: SizedBox(
          height: h,
          child: Stack(
            children: [
              Positioned(
                left: (84 / baseWidth) * w,
                top: (156 / baseHeight) * h,
                child: Image.asset(
                  'assets/images/biglogo.png',
                  width: (195 / baseWidth) * w,
                  height: (184.23 / baseHeight) * h,
                ),
              ),

              Positioned(
                left: (147 / baseWidth) * w,
                top: (363 / baseHeight) * h,
                child: Text(
                  'Log In',
                  style: TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.w800,
                    fontSize: (24 / baseWidth) * w,
                    color: const Color(0xFF1E90FF),
                  ),
                ),
              ),

              _InputContainer(
                left: 27,
                top: 523,
                label: 'Email',
                controller: _emailController,
                isPassword: false,
              ),

              _InputContainer(
                left: 26,
                top: 600,
                label: 'Password',
                controller: _passwordController,
                isPassword: true,
                obscureText: _obscurePassword,
                onEyeTap: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),

              Positioned(
                left: (102 / baseWidth) * w,
                top: (690 / baseHeight) * h,
                child: _LoginButton(
                  width: (180 / baseWidth) * w,
                  height: (60 / baseHeight) * h,
                  onTap: () {
                    if (_isLoginValid()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MainScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Invalid email or password'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                ),
              ),

              Positioned(
                left: (135 / baseWidth) * w,
                top: (765 / baseHeight) * h,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                        const LoginForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Forgot password?',
                    style: TextStyle(
                      fontFamily: 'Aleo',
                      fontWeight: FontWeight.w800,
                      fontSize: (16 / baseWidth) * w,
                      height: 1.4,
                      letterSpacing: -0.16,
                      color: const Color(0xFF138EE6),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////// INPUT CONTAINER //////////////////

class _InputContainer extends StatelessWidget {
  final double left;
  final double top;
  final String label;
  final TextEditingController controller;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? onEyeTap;

  const _InputContainer({
    required this.left,
    required this.top,
    required this.label,
    required this.controller,
    required this.isPassword,
    this.obscureText = false,
    this.onEyeTap,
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
      child: SizedBox(
        width: (335 / baseWidth) * w,
        height: (69 / baseHeight) * h,
        child: Stack(
          children: [
            Positioned(
              top: (-2.5 / baseHeight) * h,
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Aleo',
                  fontWeight: FontWeight.w500,
                  fontSize: (20 / baseWidth) * w,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              top: (23 / baseHeight) * h,
              child: Container(
                width: (335 / baseWidth) * w,
                height: (46 / baseHeight) * h,
                padding: EdgeInsets.symmetric(
                  horizontal: (14 / baseWidth) * w,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200),
                ),
                child: TextField(
                  controller: controller,
                  obscureText: isPassword ? obscureText : false,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    suffixIcon: isPassword
                        ? IconButton(
                      icon: Icon(
                        obscureText
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: onEyeTap,
                    )
                        : null,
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

//////////////// LOGIN BUTTON //////////////////

class _LoginButton extends StatelessWidget {
  final double width;
  final double height;
  final VoidCallback onTap;

  const _LoginButton({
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
              'Log In',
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
