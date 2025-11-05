import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PayementSuccessDialog {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Container(
            height: 400.h,
            width: 327.w,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white, // White background
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/Done.png", height: 120.h),
                20.h.verticalSpace,
                Text(
                  "Payment Success",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                10.h.verticalSpace,
                Text(
                  "Your payment has been successful, you can have a consultation session with your trusted doctor",
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                30.h.verticalSpace,
                const CircularProgressIndicator(
                  color: Color(0xFF199A8E), // Green loader
                  strokeWidth: 3,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
