import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:medics/widgets/category_item.dart';
import 'package:medics/widgets/doctor_card.dart';

import '../routes/app_routes.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Find your desire\nhealth solution",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                "assets/icons/Notification.svg",
                width: 24.w,
                height: 24.h,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Container(
                height: 50.h,
                width: 324.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(29.r),
                ),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: "Search doctor, drugs, articles...",
                    hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: SvgPicture.asset(
                        "assets/icons/search.svg",
                        width: 20.w,
                        height: 20.h,
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryItem(
                    iconPath: "assets/icons/Doctor.svg",
                    label: "Doctor",
                  ),
                  CategoryItem(
                    iconPath: "assets/icons/Pharmacy.svg",
                    label: "Pharmacy",
                  ),
                  CategoryItem(
                    iconPath: "assets/icons/Hospital.svg",
                    label: "Hospital",
                  ),
                  CategoryItem(
                    iconPath: "assets/icons/Ambulance.svg",
                    label: "Ambulance",
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Container(
                height: 135.h,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),

                  borderRadius: BorderRadius.circular(10.r),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/banner.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Top Doctors",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.topdocscreen);
                    },
                    child: Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF199A8E),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

              SizedBox(
                height: 173.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    DoctorCard(
                      imagePath: "assets/images/doc1.png",
                      name: "Dr. Stella Kane",
                      specialization: "Cardiologist",
                      rating: "4.9",
                      distance: "800m away",
                    ),
                    SizedBox(width: 10.w),
                    DoctorCard(
                      imagePath: "assets/images/doc2.png",
                      name: "Dr. John Doe",
                      specialization: "Neurologist",
                      rating: "4.8",
                      distance: "1km away",
                    ),
                    SizedBox(width: 10.w),
                    DoctorCard(
                      imagePath: "assets/images/doc3.png",
                      name: "Dr. Mary Smith",
                      specialization: "Dentist",
                      rating: "4.7",
                      distance: "2km away",
                    ),
                    SizedBox(width: 10.w),
                    DoctorCard(
                      imagePath: "assets/images/doc1.png",
                      name: "Dr. Alex Brown",
                      specialization: "Dermatologist",
                      rating: "4.9",
                      distance: "900m away",
                    ),
                    SizedBox(width: 10.w),
                    DoctorCard(
                      imagePath: "assets/images/doc3.png",
                      name: "Dr. Emma Wilson",
                      specialization: "Pediatrician",
                      rating: "4.6",
                      distance: "1.2km away",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Health article",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.articlescreen);
                    },
                    child: Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF199A8E),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
