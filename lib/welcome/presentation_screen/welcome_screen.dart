import 'package:financial_app/common_widget/big_text.dart';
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
          Container(
              height: 370,
              width: 370,
              child: Image.asset(AppImages.welcomeImage)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BigText(
                text: 'Welcome to',
              ),
              SizedBox(
                width: 7,
              ),
              BigText(
                text: 'YouGrow',
                color: AppColors.primary,
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          BigText(
            text:
                'Yougrow: Smart, simple, and designed for your financial journey. Grow your wealth, own your future - only with Yougrow',
            size: 14,
            fontWeight: FontWeight.normal,
          ),
        ],
      ),
    );
  }
}
