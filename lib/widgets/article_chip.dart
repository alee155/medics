import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArticleChip extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const ArticleChip({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // optional tap action
      child: Container(
        height: 50.h,
        width: 118.w,
        decoration: BoxDecoration(
          color: const Color(0xFF199A8E),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
