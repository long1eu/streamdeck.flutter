import 'package:flutter/material.dart';

class TapperLoadingIndicator extends StatelessWidget {
  const TapperLoadingIndicator({
    super.key,
    this.color,
    this.size = 64,
    this.strokeWidth = 8,
  });

  final double size;
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          // ignore: deprecated_member_use
          year2023: false,
          color: color,
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
