import 'package:financial_app/common_widget/big_text.dart';
import 'package:financial_app/common_widget/custom_text_field.dart';
import 'package:financial_app/core/constants/app_colors.dart';
import 'package:financial_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController usernameController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 82,
              child: Image.asset(AppImages.loginPageImage, fit: BoxFit.cover,),
            ),
            SizedBox(height: 14,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BigText(text: 'Log In'),
               ],
            ),
            SizedBox(height: 8,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BigText(text: 'Welcome back! Log in to continue your journey with us', fontWeight: FontWeight.w400, size: 14, color: AppColors.fontGray,),
              ],
            ),
            SizedBox(height: 24,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BigText(text: 'Enter Your Email', size: 16,),
              ],
            ),
            SizedBox(height: 8,),
            CustomTextField(controller: usernameController, label: "username",),
          ],
        ),
      ),
    );
  }
}
