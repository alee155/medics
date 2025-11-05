import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:medics/routes/app_routes.dart';

class ChatdoctorScreen extends StatefulWidget {
  const ChatdoctorScreen({super.key});

  @override
  State<ChatdoctorScreen> createState() => _ChatdoctorScreenState();
}

class _ChatdoctorScreenState extends State<ChatdoctorScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {"text": "Hello Doctor 👋", "isMe": true, "time": "10:12 AM"},
    {
      "text": "Hi Ali, how can I help you today?",
      "isMe": false,
      "time": "10:13 AM",
    },
    {
      "text": "I have a headache since morning 😔",
      "isMe": true,
      "time": "10:14 AM",
    },
    {
      "text": "Don’t worry, take some rest and drink water 💧",
      "isMe": false,
      "time": "10:15 AM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // ✅ background goes behind app bar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        iconTheme: const IconThemeData(
          color: Colors.white, // 👈 makes back icon white
        ),
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundImage: const AssetImage("assets/images/doc3.png"),
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Dr. Sarah Johnson",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white, // text visible on bg
                    ),
                  ),
                  Text(
                    "Online",
                    style: TextStyle(fontSize: 12.sp, color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.audiocall);
            },
            child: Icon(Icons.call, color: Colors.white, size: 22.sp),
          ),
          SizedBox(width: 15.w),
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.videocallscreen);
            },

            child: Icon(Icons.videocam, color: Colors.white, size: 22.sp),
          ),
          SizedBox(width: 15.w),
        ],
      ),

      body: Stack(
        children: [
          // ✅ Background image
          Positioned.fill(
            child: Image.asset(
              "assets/images/profile_bg.jpg", // put your chat bg here
              fit: BoxFit.cover,
            ),
          ),

          // ✅ Messages + input
          Column(
            children: [
              SizedBox(height: kToolbarHeight + 50.h), // space for appbar
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(16.w),
                  children: messages.map((msg) {
                    final isMe = msg["isMe"] as bool;
                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 6.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 10.h,
                        ),
                        constraints: BoxConstraints(maxWidth: 260.w),
                        decoration: BoxDecoration(
                          color: isMe
                              ? const Color(0xFF199A8E).withOpacity(0.9)
                              : Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.r),
                            topRight: Radius.circular(16.r),
                            bottomLeft: isMe
                                ? Radius.circular(16.r)
                                : Radius.zero,
                            bottomRight: isMe
                                ? Radius.zero
                                : Radius.circular(16.r),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              msg["text"],
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: isMe ? Colors.white : Colors.black87,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Text(
                                msg["time"],
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: isMe ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              _buildMessageInput(),
            ],
          ),
        ],
      ),
    );
  }

  /// ✍️ Input bar
  Widget _buildMessageInput() {
    return Container(
      margin: EdgeInsets.all(12.w),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        children: [
          Icon(Icons.add_circle, color: Colors.teal, size: 28.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Type your message...",
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.emoji_emotions_outlined, color: Colors.grey, size: 26.sp),
          SizedBox(width: 10.w),
          CircleAvatar(
            radius: 22.r,
            backgroundColor: const Color(0xff199A8E),
            child: const Icon(Icons.send, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
