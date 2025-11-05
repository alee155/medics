import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medics/widgets/upcoming_schedule_card.dart';

class UpcomingScreen extends StatelessWidget {
  const UpcomingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          UpcomingScheduleCard(
            doctorName: "Dr. Marcus Horizon",
            specialty: "Cardiologist",
            imagePath: "assets/images/doc3.png",
            date: "26/06/2022",
            time: "10:30 AM",
            status: "Confirmed",
            onCancel: () {},
            onReschedule: () {},
          ),
          UpcomingScheduleCard(
            doctorName: "Dr. Sarah Connor",
            specialty: "Dermatologist",
            imagePath: "assets/images/doc2.png",
            date: "28/06/2022",
            time: "02:00 PM",
            status: "Confirmed",
            onCancel: () {},
            onReschedule: () {},
          ),
          UpcomingScheduleCard(
            doctorName: "Dr. John Carter",
            specialty: "Neurologist",
            imagePath: "assets/images/doc1.png",
            date: "30/06/2022",
            time: "11:15 AM",
            status: "Pending",
            onCancel: () {},
            onReschedule: () {},
          ),
          UpcomingScheduleCard(
            doctorName: "Dr. Emily Smith",
            specialty: "Pediatrician",
            imagePath: "assets/images/doc3.png",
            date: "02/07/2022",
            time: "09:00 AM",
            status: "Confirmed",
            onCancel: () {},
            onReschedule: () {},
          ),
          UpcomingScheduleCard(
            doctorName: "Dr. Alex Johnson",
            specialty: "Orthopedic",
            imagePath: "assets/images/doc2.png",
            date: "04/07/2022",
            time: "04:30 PM",
            status: "Confirmed",
            onCancel: () {},
            onReschedule: () {},
          ),
        ],
      ),
    );
  }
}
