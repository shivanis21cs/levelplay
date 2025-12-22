import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'pastsession_screen.dart';
import 'newsession_screen.dart';
import 'learn_screen.dart';
import 'notify_screen.dart';
import '../widgets/bottom_navbar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 2;

  final List<Widget> _screens = const [
    PastSessionScreen(),
    NewSessionScreen(),
    HomeScreen(),
    LearnScreen(),
    NotifyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavbar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
