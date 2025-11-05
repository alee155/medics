import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medics/screens/homescreen.dart';
import 'package:medics/screens/message_screen.dart';
import 'package:medics/screens/profile_screen.dart';
import 'package:medics/screens/schedule_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    Homescreen(),
    ScheduleScreen(),
    MessageScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF199A8E),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false, // hide selected label
        showUnselectedLabels: false, // hide unselected label
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/navhome.svg',
              color: _currentIndex == 0 ? const Color(0xFF199A8E) : Colors.grey,
              height: 21.h,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/navcalendar.svg',
              color: _currentIndex == 1 ? const Color(0xFF199A8E) : Colors.grey,
              height: 21.h,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/navmessage.svg',
              color: _currentIndex == 2 ? const Color(0xFF199A8E) : Colors.grey,
              height: 21.h,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/navprofile.svg',
              color: _currentIndex == 3 ? const Color(0xFF199A8E) : Colors.grey,
              height: 21.h,
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
