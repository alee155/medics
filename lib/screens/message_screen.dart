import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final List<Map<String, dynamic>> _chats = [
    {
      "name": "Dr. Marcus Horizon",
      "lastMessage": "Hello, I am available for your appointment.",
      "time": "10:30 AM",
      "image": "assets/images/doc3.png",
      "unread": 2,
    },
    {
      "name": "Dr. Alex Johnson",
      "lastMessage": "Can we move your appointment to 4 PM?",
      "time": "09:15 AM",
      "image": "assets/images/doc2.png",
      "unread": 0,
    },
    {
      "name": "Dr. Emily Carter",
      "lastMessage": "Your reports look good, keep it up.",
      "time": "Yesterday",
      "image": "assets/images/doc1.png",
      "unread": 1,
    },
    {
      "name": "Dr. Daniel Lee",
      "lastMessage": "Let’s follow up next week.",
      "time": "Mon",
      "image": "assets/images/doc3.png",
      "unread": 0,
    },
  ];

  String _searchQuery = "";
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    final filteredChats = _chats.where((chat) {
      final name = chat["name"].toString().toLowerCase();
      final lastMessage = chat["lastMessage"].toString().toLowerCase();
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || lastMessage.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                autofocus: true,
                decoration: InputDecoration(
                  hintText: "Search...",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16.sp),
                ),
                style: TextStyle(color: Colors.black, fontSize: 16.sp),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              )
            : Text(
                "Message",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              _isSearching
                  ? "assets/icons/Close.svg"
                  : "assets/icons/Search.svg",
              width: 24.w,
              height: 24.h,
            ),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _isSearching = false;
                  _searchQuery = "";
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(0.5),
          child: Container(color: Colors.grey.shade300, height: 0.5),
        ),
      ),
      body: Stack(
        children: [
          ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            itemCount: filteredChats.length,
            separatorBuilder: (_, __) =>
                Divider(color: Colors.grey.shade300, height: 0.5),
            itemBuilder: (context, index) {
              final chat = filteredChats[index];
              return SizedBox(
                height: 70.h,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26.r,
                      backgroundImage: AssetImage(chat["image"]),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  chat["name"],
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                chat["time"],
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  chat["lastMessage"],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                              if (chat["unread"] > 0)
                                Container(
                                  margin: EdgeInsets.only(left: 6.w),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF199A8E),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Text(
                                    "${chat["unread"]}",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Floating Chat Icon
          Positioned(
            bottom: 20.h,
            right: 20.w,
            child: GestureDetector(
              onTap: () {
                // Action when tapped
              },
              child: Image.asset(
                "assets/images/dochat.png",
                height: 60.h,
                width: 60.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
