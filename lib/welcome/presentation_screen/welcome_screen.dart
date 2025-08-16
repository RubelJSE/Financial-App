import 'package:financial_app/core/constants/app_colors.dart';
import 'package:financial_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImages.welcomeImage),

        ],
      ),
    );
  }
}
