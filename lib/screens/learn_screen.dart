import 'package:flutter/material.dart';
import 'setting_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  int selectedIndex = -1; // -1 = show cards

  // 🔹 AI CHAT STATE (ADDED)
  final TextEditingController _aiController = TextEditingController();
  final List<String> messages = [];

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
          // 🔹 BACKGROUND IMAGE
          Positioned(
            left: (17 / baseWidth) * w,
            top: (45.35 / baseHeight) * h,
            child: Image.asset(
              'assets/images/learnbg.png',
              width: (332.04 / baseWidth) * w,
              height: (373.53 / baseHeight) * h,
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 BACK ARROW
          Positioned(
            left: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: GestureDetector(
              onTap: () {
                if (selectedIndex != -1) {
                  setState(() => selectedIndex = -1);
                } else {
                  Navigator.pop(context);
                }
              },
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF1E90FF),
                size: 26,
              ),
            ),
          ),

          // 🔹 HEADING
          Positioned(
            left: (60 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: Text(
              selectedIndex == -1
                  ? 'Ready To Level Up Today?'
                  : selectedIndex == 0
                  ? 'Comparison'
                  : selectedIndex == 1
                  ? 'AI Feedback'
                  : 'Video',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔹 SETTINGS ICON
          Positioned(
            right: (20 / baseWidth) * w,
            top: (78 / baseHeight) * h,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
              child:
              const Icon(Icons.settings, color: Colors.white, size: 26),
            ),
          ),

          // 🔹 MAIN CONTENT
          if (selectedIndex == -1) ..._cards(context)
          else if (selectedIndex == 0) _comparisonContent(w, h)
          else if (selectedIndex == 1) _aiContent(w, h)
            else if (selectedIndex == 2) _videoContent(),
        ],
      ),
    );
  }

  // 🔹 LEARN CARDS
  List<Widget> _cards(BuildContext context) {
    return [
      _learnCard(context,
          top: 265,
          icon: 'assets/images/learn1.png',
          title: 'Comparision',
          desc: 'Master the art of analyzing different concepts side by side',
          index: 0),
      _learnCard(context,
          top: 410,
          icon: 'assets/images/learnai.png',
          title: 'AI Generated Feedback',
          desc: 'Get personalized insights powered by advanced AI',
          index: 1),
      _learnCard(context,
          top: 555,
          icon: 'assets/images/learnvideo.png',
          title: 'Video',
          desc: 'Learn through video',
          index: 2),
    ];
  }

  // 🔹 LEARN CARD
  Widget _learnCard(
      BuildContext context, {
        required double top,
        required String icon,
        required String title,
        required String desc,
        required int index,
      }) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Positioned(
      left: (31 / 375) * w,
      top: (top / 812) * h,
      child: GestureDetector(
        onTap: () {
          setState(() => selectedIndex = index);
        },
        child: Container(
          width: (325 / 375) * w,
          height: (110 / 812) * h,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/learnframe.png'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 20,
                top: 23,
                child: Image.asset(icon, width: 64, height: 64),
              ),
              Positioned(
                left: 110,
                top: 14,
                child: SizedBox(
                  width: 189,
                  child: Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              Positioned(
                left: 110,
                top: 55,
                child: SizedBox(
                  width: 189,
                  child: Text(desc,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 COMPARISON CONTENT (UNCHANGED)
  Widget _comparisonContent(double w, double h) =>
      Center(child: _blueText('Comparison Content'));

  // 🔹 VIDEO CONTENT (UNCHANGED)
  Widget _videoContent() =>
      Center(child: _blueText('Video Content'));

  // =====================================================
  // 🔹 AI CONTENT (ONLY NEW ADDITION)
  // =====================================================
  Widget _aiContent(double w, double h) {
    const bw = 375.0;
    const bh = 812.0;

    return Stack(
      children: [
        // HELLO BOX
        Positioned(
          left: (313 / bw) * w,
          top: (163 / bh) * h,
          child: Container(
            width: (76 / bw) * w,
            height: (33 / bh) * h,
            decoration: BoxDecoration(
              color: const Color(0xFF007BFF),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Hello',
              style:
              TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        // QUESTION BOX
        Positioned(
          left: 0,
          top: (244 / bh) * h,
          child: Container(
            width: (254 / bw) * w,
            height: (59 / bh) * h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: const Text(
              'How can I help you today',
              style:
              TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        // CHAT MESSAGES
        Positioned(
          left: 20,
          right: 20,
          top: (330 / bh) * h,
          bottom: (120 / bh) * h,
          child: ListView.builder(
            itemCount: messages.length,
            itemBuilder: (_, i) => Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF007BFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(messages[i],
                    style: const TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ),

        // INPUT BAR
        Positioned(
          left: (15 / bw) * w,
          top: (610 / bh) * h,
          child: Container(
            width: (340 / bw) * w,
            height: (61 / bh) * h,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF003874),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _aiController,
                      decoration: const InputDecoration(
                        hintText: 'Type Here......',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.mic, color: Colors.white),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () {
                    if (_aiController.text.isEmpty) return;
                    setState(() {
                      messages.add(_aiController.text);
                      _aiController.clear();
                      Future.delayed(const Duration(milliseconds: 500), () {
                        setState(() {
                          messages.add('I am here to help you 👍');
                        });
                      });
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _blueText(String text) => Text(
    text,
    style: const TextStyle(
      color: Color(0xFF007BFF),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  );
}
