import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medics/widgets/top_doc_widget.dart';

class TopDocScreen extends StatefulWidget {
  const TopDocScreen({super.key});

  @override
  State<TopDocScreen> createState() => _TopDocScreenState();
}

class _TopDocScreenState extends State<TopDocScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Top Doctors"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(10.w),
        child: SingleChildScrollView(
          child: Column(
            children: const [
              TopDocWidget(
                imagePath: "assets/images/top1.png",
                name: "Dr. Mary Smith",
                specialty: "Dentist",
                rating: "4.3",
                distance: "900m away",
              ),
              TopDocWidget(
                imagePath: "assets/images/top2.png",
                name: "Dr. John Doe",
                specialty: "Cardiologist",
                rating: "4.7",
                distance: "1.2km away",
              ),
              TopDocWidget(
                imagePath: "assets/images/top3.png",
                name: "Dr. Stella Kane",
                specialty: "Chardiologist",
                rating: "4.9",
                distance: "800m away",
              ),
              TopDocWidget(
                imagePath: "assets/images/top4.png",
                name: "Dr. Emily Clark",
                specialty: "Pediatrician",
                rating: "4.5",
                distance: "2.1km away",
              ),
              TopDocWidget(
                imagePath: "assets/images/top5.png",
                name: "Dr. Michael Lee",
                specialty: "Neurologist",
                rating: "4.6",
                distance: "1.5km away",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
