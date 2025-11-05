import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medics/widgets/health_stats_row.dart';
import 'package:medics/widgets/profile_menu_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/profile_bg.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Stack(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/top2.png"),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: MediaQuery.of(context).size.width / 2 - 60,
                  child: SvgPicture.asset(
                    "assets/icons/camera.svg",
                    width: 26.w,
                    height: 26.h,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 250.h,
            left: 40.w,
            right: 40.w,
            child: HealthStatsRow(
              stats: [
                HealthStat(
                  iconPath: "assets/icons/Heartbeat.svg",
                  label: "Heart rate",
                  value: "215bpm",
                ),
                HealthStat(
                  iconPath: "assets/icons/Fire.svg",
                  label: "Calories",
                  value: "756cal",
                ),
                HealthStat(
                  iconPath: "assets/icons/Barbell.svg",
                  label: "Weight",
                  value: "103lbs",
                ),
              ],
            ),
          ),

          // Bottom container with menu
          Positioned(
            top: 350.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    ProfileMenuItem(
                      iconPath: 'assets/images/Mysaved.png',
                      title: 'My Saved',
                    ),
                    ProfileMenuItem(
                      iconPath: 'assets/images/Appointmnet.png',
                      title: 'Appointment',
                    ),
                    ProfileMenuItem(
                      iconPath: 'assets/images/Paymentmethod.png',
                      title: 'Payment Method',
                    ),
                    ProfileMenuItem(
                      iconPath: 'assets/images/Faq.png',
                      title: 'FAQs',
                    ),
                    ProfileMenuItem(
                      iconPath: 'assets/images/logout.png',
                      title: 'Logout',
                      titleColor: Colors.red,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
