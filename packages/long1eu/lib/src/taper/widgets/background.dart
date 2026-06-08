import 'package:flutter/material.dart';

class TaperBackground extends StatelessWidget {
  const TaperBackground({super.key, required this.child, this.glowColor});

  final Widget child;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.scaffoldBackgroundColor,
      child: child,
    );
  }
}
