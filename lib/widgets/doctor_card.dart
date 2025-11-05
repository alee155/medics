import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class DoctorCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String specialization;
  final String rating;
  final String distance;

  const DoctorCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.doctorDetails);
      },
      child: Container(
        height: 173.h,
        width: 121.w,
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            CircleAvatar(radius: 40.r, backgroundImage: AssetImage(imagePath)),
            SizedBox(height: 10.h),
            Text(
              name,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              specialization,
              style: TextStyle(
                fontSize: 9.sp,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 13.h,
                  width: 28.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F3F1),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        "assets/icons/Star.svg",
                        width: 7.w,
                        height: 8.h,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        rating,
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF199A8E),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 5.w),
                SvgPicture.asset(
                  "assets/icons/Location.svg",
                  width: 7.w,
                  height: 8.h,
                ),
                SizedBox(width: 2.w),
                Text(
                  distance,
                  style: TextStyle(
                    fontSize: 8.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
