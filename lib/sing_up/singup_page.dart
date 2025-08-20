import 'package:financial_app/common_widget/big_text.dart';
import 'package:financial_app/common_widget/custom_button.dart';
import 'package:financial_app/common_widget/custom_text_field.dart';
import 'package:financial_app/common_widget/small_text.dart';
import 'package:financial_app/log_in/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_images.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  final TextEditingController useremailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                AppImages.signupImage,
              ),
            ),
            BigText(text: 'Sign Up'),
            SizedBox(
              height: 8,
            ),
            SmallText(text: 'Join us and take control of your journey'),
            SizedBox(
              height: 24,
            ),
            CustomTextField(controller: useremailController, label: 'Enter Your Email', hintText: 'Enter Your Email', prefixIcon: Icon(Icons.person),),
            SizedBox(height: 24,),
            CustomTextField(controller: useremailController, label: 'Enter Your Password', hintText: 'Enter Your Password', prefixIcon: Icon(Icons.lock), suffixIcon: Icon(Icons.visibility_off),),
            SizedBox(height: 24,),
            CustomTextField(controller: useremailController, label: 'Confirm Password', hintText: 'Enter Your Password', prefixIcon: Icon(Icons.lock), suffixIcon: Icon(Icons.visibility_off),),
            SizedBox(height: 24,),
            CustomTextField(controller: useremailController, label: 'Phone Number', hintText: 'Enter Your Number', prefixIcon: Icon(Icons.phone),),
            SizedBox(height: 24,),
            CustomTextField(controller: useremailController, label: 'Referral ID', hintText: 'Enter referral ID', prefixIcon: Icon(Icons.groups),),
            SizedBox(height: 30,),
            CustomButton(text: 'Log in', rightWidget: Icon(Icons.arrow_forward, color: Colors.white,),),
            SizedBox(height: 16,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SmallText(text: "Already have an account?"),
                SizedBox(
                  width: 5,
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(const LoginPage());
                  },
                  child: SmallText(
                    text: 'Log in',
                    color: AppColors.singUpTectColor,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            ),
            SizedBox(height: 10,)
          ],
        ),
      ),
    );
  }
}
