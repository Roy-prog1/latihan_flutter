import 'package:flutter/material.dart';

class InteractiveAnimationPage extends StatefulWidget {
  const InteractiveAnimationPage({super.key});

  @override
  State<InteractiveAnimationPage> createState() =>
      _InteractiveAnimationPageState();
}

class _InteractiveAnimationPageState extends State<InteractiveAnimationPage> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Animation')),
      body: Center(
        child: GestureDetector(
          onTapDown: (_) {
            setState(() {
              scale = 1.3;
            });
          },
          onTapUp: (_) {
            setState(() {
              scale = 1.0;
            });
          },
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 200),
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.touch_app, color: Colors.white, size: 40),
            ),
          ),
        ),
      ),
    );
  }
}
