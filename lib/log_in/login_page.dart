import 'package:financial_app/common_widget/big_text.dart';
import 'package:financial_app/common_widget/custom_button.dart';
import 'package:financial_app/common_widget/custom_text_field.dart';
import 'package:financial_app/common_widget/small_text.dart';
import 'package:financial_app/core/constants/app_colors.dart';
import 'package:financial_app/core/constants/app_images.dart';
import 'package:financial_app/sing_up/singup_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 80,
                width: 82,
                child: Image.asset(
                  AppImages.loginPageImage,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                height: 14,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  BigText(text: 'Log In'),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  BigText(
                    text:
                        'Welcome back! Log in to continue your journey with us',
                    fontWeight: FontWeight.w400,
                    size: 14,
                    color: AppColors.fontGray,
                  ),
                ],
              ),
              SizedBox(
                height: 24,
              ),
              CustomTextField(
                controller: usernameController,
                label: "Enter Your Email",
                hintText: 'Enter Your Email',
                prefixIcon: Icon(
                  Icons.person,
                  size: 18,
                  color: AppColors.fontGray,
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(
                height: 24,
              ),
              CustomTextField(
                controller: usernameController,
                label: "Password",
                hintText: 'Enter Your Password',
                prefixIcon: Icon(
                  Icons.lock,
                  size: 18,
                  color: AppColors.fontGray,
                ),
                suffixIcon: Icon(
                  Icons.visibility_off,
                  size: 18,
                  color: AppColors.fontGray,
                ),
                obscureText: true,
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                        checkColor: Colors.white, // Color of the checkmark
                        fillColor:
                            MaterialStateProperty.resolveWith<Color>((states) {
                          if (states.contains(MaterialState.selected)) {
                            return AppColors.primary; // Color when checked
                          }
                          return Colors.white; // Color when unchecked
                        }),
                        side: const BorderSide(
                            color: AppColors.primary, width: 2.0),
                        // Optional: border color
                      ),
                      BigText(
                        text: 'Remember me',
                        size: 14,
                        color: AppColors.colorBlackA,
                        fontWeight: FontWeight.w400,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      BigText(
                        text: 'Forget Password?',
                        size: 14,
                        color: AppColors.fontRed,
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 30,
              ),
              CustomButton(
                text: 'Log in',
                rightWidget: Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 1,
                    width: 117,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                  SizedBox(
                    width: 14,
                  ),
                  SmallText(text: 'or log in with'),
                  SizedBox(
                    width: 14,
                  ),
                  SizedBox(
                    height: 1,
                    width: 117,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 21,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 1,
                    width: 175,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                  SmallText(text: 'Or'),
                  SizedBox(
                    height: 1,
                    width: 175,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                ],
              ),
              Container(
                height: 44,
                width: 44,
                child: Image.asset(AppImages.fingerPrint),
              ),
              SizedBox(
                height: 8,
              ),
              SmallText(text: 'Fingerprint'),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 1,
                    width: 117,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                  SizedBox(
                    width: 14,
                  ),
                  SmallText(text: 'or log in with'),
                  SizedBox(
                    width: 14,
                  ),
                  SizedBox(
                    height: 1,
                    width: 117,
                    child: Container(
                      color: AppColors.lineColor,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 14,
              ),
              CustomButton(
                text: 'Continue With Google',
                textColor: AppColors.colorBlackA,
                color: AppColors.secondButtonColor,
                leftWidget: Image.asset(AppImages.googleImage),
              ),
              SizedBox(
                height: 24,
              ),
              CustomButton(
                text: 'Continue With Apple',
                textColor: AppColors.colorBlackA,
                color: AppColors.secondButtonColor,
                leftWidget: Image.asset(AppImages.appleIcon),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SmallText(text: " Don't have an account?"),
                  SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(const SingupPage());
                    },
                    child: SmallText(
                      text: 'Sing Up',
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
      ),
    );
  }
}
