
import 'package:flutter/material.dart';

class AppSubtitleText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;

  const AppSubtitleText({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.color = const Color(0xFF6B6A85),
    this.fontWeight = FontWeight.w400,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }
}
