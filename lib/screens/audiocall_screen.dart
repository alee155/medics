import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AudiocallScreen extends StatefulWidget {
  const AudiocallScreen({super.key});

  @override
  State<AudiocallScreen> createState() => _AudiocallScreenState();
}

class _AudiocallScreenState extends State<AudiocallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Light background
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top section: caller info
            Padding(
              padding: EdgeInsets.only(top: 60.h),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60.r,
                    backgroundImage: const AssetImage("assets/images/doc3.png"),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    "Dr. Sarah Johnson",
                    style: TextStyle(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "00:05", // Call duration
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Middle section: call controls
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCallButton(Icons.mic_off, "Mute"),
                    _buildCallButton(Icons.dialpad, "Keypad"),
                    _buildCallButton(Icons.volume_up, "Speaker"),
                  ],
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCallButton(Icons.person_add, "Add"),
                    _buildCallButton(Icons.videocam, "Video"),
                    _buildCallButton(Icons.contacts, "Contacts"),
                  ],
                ),
              ],
            ),

            // Bottom: End Call button
            Padding(
              padding: EdgeInsets.only(bottom: 40.h, top: 20.h),
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    radius: 35.r,
                    backgroundColor: Colors.red,
                    child: Icon(
                      Icons.call_end,
                      color: Colors.white,
                      size: 30.sp,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30.r,
          backgroundColor: Colors.grey[200], // Light background buttons
          child: Icon(icon, color: Colors.black87, size: 26.sp),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: Colors.black87),
        ),
      ],
    );
  }
}
