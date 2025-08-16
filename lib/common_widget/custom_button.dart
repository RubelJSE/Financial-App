import 'package:financial_app/common_widget/big_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Color color;
  final String? text;

  const CustomButton({
    super.key,
    this.color = const Color(0xFF3D63DD),
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      height: 54,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100),

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigText(text: text, color: Colors.white, size: 16,),
          SizedBox(width: 4,),
          Icon(Icons.arrow_forward, size: 20, color: Colors.white,),
        ],
      ),
    );
  }
}
