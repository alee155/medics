import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medics/widgets/custom_action_button.dart';

class UpcomingScheduleCard extends StatelessWidget {
  final String doctorName;
  final String specialty;
  final String imagePath;
  final String date;
  final String time;
  final String status;
  final VoidCallback? onCancel; // 👈 callback for Cancel
  final VoidCallback? onReschedule; // 👈 callback for Reschedule

  const UpcomingScheduleCard({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.imagePath,
    required this.date,
    required this.time,
    required this.status,
    this.onCancel,
    this.onReschedule,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      height: 179.h,
      width: 335.w,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE8F3F1)),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor info row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Doctor name + specialty
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctorName,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      specialty,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                // Doctor photo
                CircleAvatar(
                  radius: 28.r,
                  backgroundImage: AssetImage(imagePath),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Date, time, status row
            Row(
              children: [
                SvgPicture.asset(
                  "assets/icons/datedone.svg",
                  width: 16.w,
                  height: 16.h,
                ),
                SizedBox(width: 6.w),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 30.w),
                SvgPicture.asset(
                  "assets/icons/timecircle.svg",
                  width: 16.w,
                  height: 16.h,
                ),
                SizedBox(width: 6.w),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 30.w),
                SvgPicture.asset(
                  "assets/icons/greenconfirm.svg",
                  width: 7.w,
                  height: 7.h,
                ),
                SizedBox(width: 6.w),
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            // Action buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomActionButton(
                  text: "Cancel",
                  backgroundColor: const Color(0xFFE8F3F1),
                  textColor: Colors.black,
                  onPressed: onCancel ?? () {},
                ),
                CustomActionButton(
                  text: "Reschedule",
                  backgroundColor: const Color(0xFF199A8E),
                  textColor: Colors.white,
                  onPressed: onReschedule ?? () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
