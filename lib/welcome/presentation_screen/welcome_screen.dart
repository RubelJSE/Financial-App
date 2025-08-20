import 'package:financial_app/common_widget/big_text.dart';
import 'package:financial_app/common_widget/custom_button.dart';
import 'package:financial_app/core/constants/app_colors.dart';
import 'package:financial_app/core/constants/app_images.dart';
import 'package:financial_app/log_in/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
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
              color: AppColors.fontGray,
            ),
            SizedBox(
              height: 137,
            ),
            GestureDetector(
              onTap: (){
                Get.to(const LoginPage());
              },
                child: CustomButton(
                    text: 'Get Started',
                  rightWidget: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}
