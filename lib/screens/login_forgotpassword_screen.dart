import 'package:flutter/material.dart';
import 'login_forgotpassword1_screen.dart';

class LoginForgotPasswordScreen extends StatefulWidget {
  const LoginForgotPasswordScreen({super.key});

  @override
  State<LoginForgotPasswordScreen> createState() =>
      _LoginForgotPasswordScreenState();
}

class _LoginForgotPasswordScreenState
    extends State<LoginForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  void _onContinue() {
    if (_emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const loginForgotPassword1Screen(),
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
                top: (156 / baseHeight) * h,
                child: Image.asset(
                  'assets/images/biglogo.png',
                  width: (195 / baseWidth) * w,
                  height: (184.23 / baseHeight) * h,
                ),
              ),

              // 🔹 TITLE
              Positioned(
                left: (105 / baseWidth) * w,
                top: (363 / baseHeight) * h,
                child: Text(
                  'Forgot Password',
                  style: TextStyle(
                    fontFamily: 'Aleo',
                    fontWeight: FontWeight.w800,
                    fontSize: (24 / baseWidth) * w,
                    color: const Color(0xFF1E90FF),
                  ),
                ),
              ),

              // 🔹 EMAIL INPUT
              _InputContainer(
                left: 27,
                top: 570,
                label: 'Email',
                controller: _emailController,
              ),

              // 🔹 CONTINUE BUTTON (NOW MATCHES LOGIN BUTTON)
              Positioned(
                left: (102 / baseWidth) * w,
                top: (660 / baseHeight) * h,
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

//////////////// INPUT //////////////////

class _InputContainer extends StatelessWidget {
  final double left;
  final double top;
  final String label;
  final TextEditingController controller;

  const _InputContainer({
    required this.left,
    required this.top,
    required this.label,
    required this.controller,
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
                  textAlignVertical: TextAlignVertical.center,
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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

//////////////// BUTTON (MATCHES LOGIN) //////////////////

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
