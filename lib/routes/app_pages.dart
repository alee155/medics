import 'package:get/get.dart';
import 'package:medics/auth/create_password.dart';
import 'package:medics/auth/login_screen.dart';
import 'package:medics/auth/reset_password_screen.dart';
import 'package:medics/auth/signup_screen.dart';
import 'package:medics/auth/verifycode_screen.dart';
import 'package:medics/screens/arcticles_screen.dart';
import 'package:medics/screens/audiocall_screen.dart';
import 'package:medics/screens/bookingdoctor_screen.dart';
import 'package:medics/screens/bottomnavscreen.dart';
import 'package:medics/screens/drugsdetail_screen.dart';
import 'package:medics/screens/message_screen.dart';
import 'package:medics/screens/pharmacy_screen.dart';
import 'package:medics/screens/profile_screen.dart';
import 'package:medics/screens/schedule_screen.dart';
import 'package:medics/screens/splash_screen.dart';
import 'package:medics/screens/top_doc_screen.dart';
import 'package:medics/screens/videocall_screen.dart';
import 'package:medics/screens/welcome_screen.dart';

import '../screens/chatdoctor_screen.dart';
import '../screens/doctordetail_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.doctorDetails, page: () => const DoctorDetails()),
    GetPage(name: AppRoutes.chatDoctor, page: () => const ChatdoctorScreen()),
    GetPage(name: AppRoutes.splashScreen, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.audiocall, page: () => const AudiocallScreen()),
    GetPage(
      name: AppRoutes.videocallscreen,
      page: () => const VideocallScreen(),
    ),
    GetPage(name: AppRoutes.schedulescreen, page: () => const ScheduleScreen()),
    GetPage(name: AppRoutes.messagescreen, page: () => const MessageScreen()),
    GetPage(name: AppRoutes.articlescreen, page: () => const ArcticlesScreen()),
    GetPage(name: AppRoutes.profilescreen, page: () => const ProfileScreen()),
    GetPage(name: AppRoutes.bottomnavscreen, page: () => BottomNavScreen()),
    GetPage(name: AppRoutes.topdocscreen, page: () => TopDocScreen()),
    GetPage(
      name: AppRoutes.bookingdocsccreen,
      page: () => BookingdoctorScreen(),
    ),
    GetPage(name: AppRoutes.welcomescreen, page: () => WelcomeScreen()),
    GetPage(name: AppRoutes.loginscreen, page: () => LoginScreen()),
    GetPage(name: AppRoutes.signupscreen, page: () => SignupScreen()),
    GetPage(name: AppRoutes.forgetpassword, page: () => ResetPasswordScreen()),
    GetPage(name: AppRoutes.verifypassword, page: () => VerifyCodeScreen()),
    GetPage(name: AppRoutes.newpassword, page: () => CreateNewPassword()),
    GetPage(name: AppRoutes.pharmacyscreen, page: () => PharmacyScreen()),
    GetPage(name: AppRoutes.drugdetailsscreen, page: () => DrugsdetailScreen()),
  ];
}
