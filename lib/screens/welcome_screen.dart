import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/routes/app_routes.dart';
import 'package:medics/widgets/custom_buttons.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // centers everything
            children: [
              /// Logo
              Image.asset(
                'assets/images/logo.png',
                width: 156.w,
                height: 152.h,
                color: const Color(0xFF199A8E),
              ),
              SizedBox(height: 30.h),

              /// Heading
              Text(
                "Let’s get started!",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12.h),

              /// Subtext
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Login to enjoy the features we’ve provided, and stay healthy!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: const Color(0xFF717784),
                    height: 1.5, // better readability
                  ),
                ),
              ),
              SizedBox(height: 40.h),

              /// Login Button
              SizedBox(
                height: 56.h,
                width: double.infinity,
                child: PrimaryButton(
                  text: "Login",
                  onPressed: () {
                    Get.toNamed(AppRoutes.loginscreen);
                  },
                ),
              ),
              SizedBox(height: 16.h),

              /// Sign Up Button
              SizedBox(
                height: 56.h,
                width: double.infinity,
                child: SecondaryButton(
                  text: "Sign Up",
                  onPressed: () {
                    Get.toNamed(AppRoutes.signupscreen);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
