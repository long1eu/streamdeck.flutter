import 'package:flutter/material.dart';

class TaperBackground extends StatelessWidget {
  const TaperBackground({super.key, required this.child, this.glowColor});

  final Widget child;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    final gc = glowColor ?? Colors.deepPurpleAccent;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF07070A), Color(0xFF110E1C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Subtle radial glow in the center-bottom
          Positioned(
            left: -50,
            right: -50,
            bottom: -90,
            height: 160,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [gc.withAlpha(30), gc.withAlpha(0)],
                ),
              ),
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}
