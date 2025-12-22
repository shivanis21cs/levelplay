import 'package:flutter/material.dart';
import 'user_login_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _onSignIn() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const UserLoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    const baseWidth = 375.0;
    const baseHeight = 812.0;

    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: SizedBox(
          height: h,
          child: Stack(
            children: [
              // 🔹 BIG LOGO
              Positioned(
                left: (84 / baseWidth) * w,
                top: (130 / baseHeight) * h,
                child: Image.asset(
                  'assets/images/biglogo.png',
                  width: (195 / baseWidth) * w,
                  height: (184.23 / baseHeight) * h,
                ),
              ),

              // 🔹 TITLE
              Positioned(
                left: (145 / baseWidth) * w,
                top: (335 / baseHeight) * h,
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.w800,
                    fontSize: (24 / baseWidth) * w,
                    color: const Color(0xFF1E90FF),
                  ),
                ),
              ),

              // 🔹 EMAIL
              _InputContainer(
                left: 27,
                top: 490,
                label: 'Email',
                controller: _emailController,
                isPassword: false,
              ),

              // 🔹 PASSWORD
              _InputContainer(
                left: 26,
                top: 570,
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

              // 🔹 CONFIRM PASSWORD
              _InputContainer(
                left: 26,
                top: 647,
                label: 'Confirm Password',
                controller: _confirmPasswordController,
                isPassword: true,
                obscureText: _obscureConfirmPassword,
                onEyeTap: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
              ),

              // 🔹 SIGN IN BUTTON
              Positioned(
                left: (105 / baseWidth) * w,
                top: (730 / baseHeight) * h,
                child: _ActionButton(
                  width: (160 / baseWidth) * w,
                  height: (50 / baseHeight) * h,
                  text: 'Sign In',
                  onTap: _onSignIn,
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
            // 🔹 Label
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

            // 🔹 Input box (TEXT CENTER FIXED)
            Positioned(
              top: (23 / baseHeight) * h,
              child: Container(
                width: (325 / baseWidth) * w,
                height: (40 / baseHeight) * h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200),
                ),
                child: TextField(
                  controller: controller,
                  obscureText: isPassword ? obscureText : false,
                  textAlignVertical: TextAlignVertical.center,
                  style: const TextStyle(height: 1.0),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: (14 / baseWidth) * w,
                      vertical: (10 / baseHeight) * h,
                    ),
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

//////////////// BUTTON //////////////////

class _ActionButton extends StatelessWidget {
  final double width;
  final double height;
  final String text;
  final VoidCallback onTap;

  const _ActionButton({
    required this.width,
    required this.height,
    required this.text,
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
              text,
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
    );
  }
}
