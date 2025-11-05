import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SaleProductCard extends StatelessWidget {
  final String name;
  final String quantity;
  final String originalPrice;
  final String salePrice;
  final String image;
  final VoidCallback? onAddTap;

  const SaleProductCard({
    super.key,
    required this.name,
    required this.quantity,
    required this.originalPrice,
    required this.salePrice,
    required this.image,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 118.w,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        children: [
          SizedBox(height: 5.h),
          Image.asset(image, width: 58.w, height: 58.h),
          SizedBox(height: 10.h),
          Text(
            name,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            quantity,
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                salePrice,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
              Text(
                originalPrice,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              GestureDetector(
                onTap: onAddTap,
                child: SvgPicture.asset(
                  "assets/icons/add.svg",
                  width: 18.w,
                  height: 18.h,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
