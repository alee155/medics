import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/custom_text_field.dart';

import '../routes/app_routes.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool isEmailSelected = true;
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
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Forgot Your Password?",
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "Enter your email or your phone number, we will send you a confirmation code",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 20.h),
            // Custom Tab Bar
            Container(
              height: 51.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(29.r),
              ),
              child: Row(
                children: [
                  // Email Tab
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isEmailSelected = true;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        decoration: BoxDecoration(
                          color: isEmailSelected
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(29.r),
                        ),
                        child: Center(
                          child: Text(
                            "Email",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: isEmailSelected
                                  ? const Color(0xFF199A8E)
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Phone Tab
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isEmailSelected = false;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        decoration: BoxDecoration(
                          color: !isEmailSelected
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(29.r),
                        ),
                        child: Center(
                          child: Text(
                            "Phone",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: !isEmailSelected
                                  ? const Color(0xFF199A8E)
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            if (isEmailSelected)
              CustomTextField(
                hintText: "Enter your email",
                iconPath: "assets/icons/Email.svg",
                controller: emailController,
                showValidTick: isEmailValid,
              )
            else
              CustomTextField(
                hintText: "Enter your phone number",
                iconPath: "assets/icons/call.svg",
              ),
            SizedBox(height: 30.h),
            SizedBox(
              height: 56.h,
              width: double.infinity,
              child: PrimaryButton(
                text: "Reset Password",
                onPressed: () {
                  Get.toNamed(AppRoutes.verifypassword);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
