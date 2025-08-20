import 'package:financial_app/common_widget/big_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Color color;
  final String text; // <-- text should not be nullable
  final Color textColor;
  final Widget? leftWidget;
  final Widget? rightWidget;

  const CustomButton({
    super.key,
    this.color = const Color(0xFF3D63DD),
    required this.text,
    this.textColor = Colors.white,
    this.leftWidget,
    this.rightWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 54,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leftWidget != null) ...[
            leftWidget!,
            const SizedBox(width: 10),
          ],
          BigText(text: text, color: textColor, size: 16),
          if (rightWidget != null) ...[
            const SizedBox(width: 4),
            rightWidget!,
          ],
        ],
      ),
    );
  }
}
