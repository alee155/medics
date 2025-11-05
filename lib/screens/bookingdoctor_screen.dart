import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medics/widgets/appointment_date_widget.dart';
import 'package:medics/widgets/appointment_reason_widget.dart';
import 'package:medics/widgets/custom_buttons.dart';
import 'package:medics/widgets/payement_success_dialog.dart';
import 'package:medics/widgets/payment_details_widget.dart';
import 'package:medics/widgets/payment_method_widget.dart';
import 'package:medics/widgets/top_doc_widget.dart';

class BookingdoctorScreen extends StatefulWidget {
  const BookingdoctorScreen({super.key});

  @override
  State<BookingdoctorScreen> createState() => _BookingdoctorScreenState();
}

class _BookingdoctorScreenState extends State<BookingdoctorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Appointment",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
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
              AppointmentDateWidget(
                dateText: "Wednesday, Jun 23, 2021 | 10:00 AM",
                onChange: () {
                  debugPrint("Change date tapped");
                },
              ),
              AppointmentReasonWidget(
                reasonText: "Chest pain",
                onChange: () {
                  debugPrint("Change reason tapped");
                },
              ),
              PaymentDetailsWidget(
                consultationFee: "Rs: 600",
                adminFee: "Rs: 600",
                discount: "-",
                total: "Rs 1200",
              ),

              PaymentMethodWidget(
                imagePath: "assets/images/VISA.png",
                cardNumber: "**** **** **** 1234",
                onChange: () {
                  debugPrint("Change payment method tapped");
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
        child: Padding(
          padding: EdgeInsets.only(top: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Total",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    "RS 1200",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 50.h,
                width: 192.w,
                child: PrimaryButton(
                  text: "Book",
                  onPressed: () {
                    PayementSuccessDialog.show(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
