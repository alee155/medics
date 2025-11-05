import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideocallScreen extends StatefulWidget {
  const VideocallScreen({super.key});

  @override
  State<VideocallScreen> createState() => _VideocallScreenState();
}

class _VideocallScreenState extends State<VideocallScreen> {
  bool isMuted = false;
  bool isVideoOff = false;

  // Drag position state
  double localVideoX = 15;
  double localVideoY = 130;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // let video go under appbar
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.black.withOpacity(0.3),
        elevation: 0,
        leading: Padding(
          padding: EdgeInsets.only(left: 12.w),
          child: CircleAvatar(
            radius: 20.r,
            backgroundImage: const AssetImage("assets/images/doc3.png"),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Dr. Sarah Johnson",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              "00:45",
              style: TextStyle(fontSize: 14.sp, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.white, size: 26.sp),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // Remote video background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/doc3.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Gradient overlay for readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                  Colors.black.withOpacity(0.4),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Draggable local preview
          Positioned(
            bottom: localVideoY.h,
            right: localVideoX.w,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  localVideoX = (localVideoX - details.delta.dx).clamp(
                    0.0,
                    MediaQuery.of(context).size.width - 100.w,
                  );
                  localVideoY = (localVideoY - details.delta.dy).clamp(
                    0.0,
                    MediaQuery.of(context).size.height - 140.h - 100.h,
                  );
                });
              },

              child: Container(
                height: 140.h,
                width: 100.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: const Offset(2, 4),
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage("assets/images/top1.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Bottom control bar
          Positioned(
            bottom: 40.h,
            left: 40.w,
            right: 40.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30.r),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildControlButton(
                        icon: isMuted ? Icons.mic_off : Icons.mic,
                        color: Colors.white,
                        onTap: () {
                          setState(() {
                            isMuted = !isMuted;
                          });
                        },
                      ),
                      _buildControlButton(
                        icon: isVideoOff ? Icons.videocam_off : Icons.videocam,
                        color: Colors.white,
                        onTap: () {
                          setState(() {
                            isVideoOff = !isVideoOff;
                          });
                        },
                      ),
                      _buildControlButton(
                        icon: Icons.cameraswitch,
                        color: Colors.white,
                        onTap: () {},
                      ),
                      _buildControlButton(
                        icon: Icons.call_end,
                        color: Colors.white,
                        bgColor: Colors.redAccent,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    Color? bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 26.r,
        backgroundColor: bgColor ?? Colors.white.withOpacity(0.25),
        child: Icon(icon, color: color, size: 26.sp),
      ),
    );
  }
}
