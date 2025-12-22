import 'package:flutter/material.dart';
import 'user_login_screen.dart';

class loginForgotPassword1Screen extends StatefulWidget {
  const loginForgotPassword1Screen({super.key});

  @override
  State<loginForgotPassword1Screen> createState() =>
      _UserForgotPassword1ScreenState();
}

class _UserForgotPassword1ScreenState
    extends State<loginForgotPassword1Screen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _onContinue() {
    final password = _passwordController.text.trim();
    final confirm = _confirmPasswordController.text.trim();

    if (password.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const UserLoginScreen(),
      ),
          (route) => false,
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
                top: (156 / baseHeight) * h,
                child: Image.asset(
                  'assets/images/biglogo.png',
                  width: (195 / baseWidth) * w,
                  height: (184.23 / baseHeight) * h,
                ),
              ),

              // 🔹 TITLE
              Positioned(
                left: (110 / baseWidth) * w,
                top: (363 / baseHeight) * h,
                child: Text(
                  'Reset Password',
                  style: TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.w800,
                    fontSize: (24 / baseWidth) * w,
                    color: const Color(0xFF1E90FF),
                  ),
                ),
              ),

              // 🔹 PASSWORD
              _InputContainer(
                left: 26,
                top: 523,
                label: 'Password',
                controller: _passwordController,
                isPassword: true,
                obscureText: _obscurePassword,
                onEyeTap: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
              ),

              // 🔹 CONFIRM PASSWORD
              _InputContainer(
                left: 26,
                top: 600,
                label: 'Confirm Password',
                controller: _confirmPasswordController,
                isPassword: true,
                obscureText: _obscureConfirmPassword,
                onEyeTap: () {
                  setState(() =>
                  _obscureConfirmPassword = !_obscureConfirmPassword);
                },
              ),

              // 🔹 CONTINUE BUTTON (MATCHES ALL OTHER BUTTONS)
              Positioned(
                left: (102 / baseWidth) * w,
                top: (690 / baseHeight) * h,
                child: _ActionButton(
                  width: (180 / baseWidth) * w,
                  height: (60 / baseHeight) * h,
                  text: 'Continue',
                  onTap: _onContinue,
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
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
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
