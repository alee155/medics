import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HealthStatsRow extends StatelessWidget {
  final List<HealthStat> stats;

  const HealthStatsRow({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: stats.map((stat) {
        int index = stats.indexOf(stat);
        return Row(
          children: [
            Column(
              children: [
                SvgPicture.asset(stat.iconPath, width: 27.w, height: 24.h),
                SizedBox(height: 4.h),
                Text(
                  stat.label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  stat.value,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            // Add vertical line except after the last item
            if (index != stats.length - 1)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Image.asset(
                  'assets/images/vertline.png',
                  width: 1.w,
                  height: 44.h,
                ),
              ),
          ],
        );
      }).toList(),
    );
  }
}

// Model class for each stat
class HealthStat {
  final String iconPath;
  final String label;
  final String value;

  HealthStat({
    required this.iconPath,
    required this.label,
    required this.value,
  });
}
