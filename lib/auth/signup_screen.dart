import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/custom_text_field.dart';
import 'package:medics/widgets/success_dialog.dart';
import 'package:medics/widgets/terms_checkbox.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _obscurePassword = true;
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  bool isEmailValid = false;
  bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      final text = emailController.text;
      setState(() {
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
          'Signup Screen',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.h.verticalSpace,

            /// Email Field
            CustomTextField(
              hintText: "Enter your email",
              iconPath: "assets/icons/user.svg",
              controller: nameController,
            ),
            10.h.verticalSpace,

            /// Name Field
            CustomTextField(
              hintText: "Enter your name",
              iconPath: "assets/icons/Email.svg",
              controller: emailController,
              showValidTick: isEmailValid,
            ),
            10.h.verticalSpace,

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
            20.h.verticalSpace,
            SizedBox(
              height: 56.h,
              width: double.infinity,
              child: PrimaryButton(
                text: "Signup",
                onPressed: () {
                  if (_isChecked) {
                    SuccessDialog.show(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please agree to the Terms of Service and Privacy Policy",
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
            20.h.verticalSpace,
            TermsCheckbox(
              value: _isChecked,
              onChanged: (val) => setState(() => _isChecked = val ?? false),
            ),
          ],
        ),
      ),
    );
  }
}
