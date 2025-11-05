import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/routes/app_routes.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/custom_text_field.dart';
import 'package:medics/widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true; // For password visibility toggle
  TextEditingController emailController = TextEditingController();
  bool isEmailValid = false;
  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      final text = emailController.text;
      setState(() {
        // Simple check for email ending
        isEmailValid =
            text.endsWith(".com") ||
            text.endsWith(".net") ||
            text.endsWith(".org") ||
            text.endsWith(".pk");
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Login Screen',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            20.h.verticalSpace,

            CustomTextField(
              hintText: "Enter your email",
              iconPath: "assets/icons/Email.svg",
              controller: emailController,
              showValidTick: isEmailValid,
            ),

            20.h.verticalSpace,

            CustomTextField(
              hintText: "Enter your password",
              iconPath: "assets/icons/Password.svg",
              obscureText: _obscurePassword,
              showToggle: true,
              onToggle: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),

            10.h.verticalSpace,
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.forgetpassword);
                },
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF199A8E),
                  ),
                ),
              ),
            ),
            20.h.verticalSpace,
            SizedBox(
              height: 56.h,
              width: double.infinity,
              child: PrimaryButton(
                text: "Login",
                onPressed: () {
                  Get.toNamed(AppRoutes.bottomnavscreen);
                },
              ),
            ),
            20.h.verticalSpace,
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Don’t have an account? ",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: "Sign Up",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF199A8E),
                    ),
                  ),
                ],
              ),
            ),
            20.h.verticalSpace,
            Image.asset('assets/images/or.png'),
            SizedBox(height: 20.h),
            20.h.verticalSpace,
            SocialLoginButton(
              iconPath: "assets/icons/Google.svg",
              text: "Sign in with Google",
              onPressed: () {
                debugPrint("Google login pressed");
              },
            ),
            10.h.verticalSpace,
            SocialLoginButton(
              iconPath: "assets/icons/Apple.svg",
              text: "Sign in with Apple",
              onPressed: () {
                debugPrint("Apple login pressed");
              },
            ),
            10.h.verticalSpace,
            SocialLoginButton(
              iconPath: "assets/icons/Facebook.svg",
              text: "Sign in with Facebook",
              onPressed: () {
                debugPrint("Facebook login pressed");
              },
            ),
          ],
        ),
      ),
    );
  }
}
