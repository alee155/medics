import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/custom_text_field.dart';

import '../routes/app_routes.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  bool _obscurePassword = true;
  TextEditingController emailController = TextEditingController();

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
              "Create New Password",
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "Create your new password to login",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 20.h),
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
            SizedBox(height: 10.h),
            CustomTextField(
              hintText: "Confirm password",
              iconPath: "assets/icons/Password.svg",
              obscureText: _obscurePassword,
              showToggle: true,
              onToggle: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
            SizedBox(height: 30.h),
            SizedBox(
              height: 56.h,
              width: double.infinity,
              child: PrimaryButton(
                text: "Reset Password",
                onPressed: () {
                  Get.toNamed(AppRoutes.welcomescreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
