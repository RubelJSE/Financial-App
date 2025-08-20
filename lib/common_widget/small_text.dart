import 'package:flutter/material.dart';

class SmallText extends StatelessWidget {

  final String? text;
  final double size;
  final Color? color;
  final String? fontFamily;
  final FontWeight fontWeight;

  const SmallText({
    super.key,
    required this.text,
    this.size = 14,
    this.color = const Color(0xFF969696),
    this.fontFamily = 'NunitoSans',
    this.fontWeight = FontWeight.w400,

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
