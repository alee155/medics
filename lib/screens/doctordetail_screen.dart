import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/routes/app_routes.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/top_doc_widget.dart';

class DoctorDetails extends StatefulWidget {
  const DoctorDetails({super.key});

  @override
  State<DoctorDetails> createState() => _DoctorDetailsState();
}

class _DoctorDetailsState extends State<DoctorDetails> {
  final List<Map<String, dynamic>> dates = List.generate(30, (index) {
    final date = DateTime.now().add(Duration(days: index));
    final dayName = [
      "Sun",
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
    ][date.weekday % 7];
    return {"day": dayName, "date": date.day, "fullDate": date};
  });

  final List<String> times = [
    "9:00 AM",
    "9:30 AM",
    "10:00 AM",
    "10:30 AM",
    "11:00 AM",
    "11:30 AM",
    "12:00 PM",
    "12:30 PM",
    "1:00 PM",
  ];

  int selectedDateIndex = 0;
  int selectedTimeIndex = -1; // No time selected initially
  bool isExpanded = false;

  final String aboutText =
      "Dr. John Doe is a highly experienced physician with over 15 years of "
      "practice in internal medicine. He specializes in patient-centered care, "
      "ensuring every patient receives the best treatment plan. "
      "Dr. Doe has been recognized for his contributions to medical research "
      "and community health initiatives.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Top Doctors"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopDocWidget(
                imagePath: "assets/images/top2.png",
                name: "Dr. John Doe",
                specialty: "Cardiologist",
                rating: "4.7",
                distance: "1.2km away",
              ),
              SizedBox(height: 20.h),
              Text(
                "About",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                aboutText,
                maxLines: isExpanded ? null : 3,
                overflow: isExpanded
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? "Show Less" : "Show More",
                  style: TextStyle(
                    color: const Color(0xFF199A8E),
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              SizedBox(height: 15.h),

              SizedBox(
                height: 80.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: dates.length,
                  itemBuilder: (context, index) {
                    final item = dates[index];
                    final isSelected = index == selectedDateIndex;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDateIndex = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        height: 64.h,
                        width: 46.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF199A8E)
                              : const Color(0xFFF9FAFB),
                          border: Border.all(color: const Color(0xFFE5E7EB)),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item["day"],
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              item["date"].toString(),
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10.h),
              Divider(color: Color(0xFFE8F3F1)),
              SizedBox(height: 10.h),
              Text(
                "Available Time",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 5.h),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: times.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 per row
                  mainAxisSpacing: 10.h,
                  crossAxisSpacing: 10.w,
                  childAspectRatio: 2.5, // width / height ratio
                ),
                itemBuilder: (context, index) {
                  final time = times[index];
                  final isSelected = index == selectedTimeIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTimeIndex = index;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF199A8E)
                            : const Color(0xFFF9FAFB),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Center(
                        child: Text(
                          time,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey, width: 1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.chatDoctor);
              },
              child: Image.asset(
                'assets/images/Button_Chat.png',
                width: 50.w,
                height: 50.h,
              ),
            ),

            SizedBox(
              height: 50.h,
              width: 266,
              child: PrimaryButton(
                text: "Book Apointment",
                onPressed: () {
                  Get.toNamed(AppRoutes.bookingdocsccreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
