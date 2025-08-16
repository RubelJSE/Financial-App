import 'dart:ui';

import 'package:flutter/material.dart';

class BigText extends StatelessWidget {
  final String? text;
  final double size;
  final Color? color;
  final String? fontFamily;
  final FontWeight fontWeight;

  const BigText({
    super.key,
    required this.text,
    this.size = 24,
    this.color = const Color(0xFF29292B),
    this.fontFamily = 'NunitoSans',
    this.fontWeight = FontWeight.w500,
  });


  @override
  Widget build(BuildContext context) {
    return Text(
      text!,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontFamily: fontFamily,
        fontWeight: fontWeight,

      ),
    );
  }
}
