import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_screen.dart';
import 'package:battary_warranty_dashboard/view/logout/logout.dart';
import 'package:battary_warranty_dashboard/view_models/all_warranty_provider.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:battary_warranty_dashboard/view_models/home_screen_provider.dart';
import 'package:battary_warranty_dashboard/view_models/notification_provider.dart';
import 'package:battary_warranty_dashboard/view_models/obscure_provider.dart';
import 'package:battary_warranty_dashboard/view_models/user_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set device orientation to portrait

  // Ensure ScreenUtil is ready
  await ScreenUtil.ensureScreenSize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const double deviceWidth = 1440.0;
  static const double deviceHeight = 1383.0;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<HomeScreenProvider>(
          create: (_) => HomeScreenProvider(),
        ),
        ChangeNotifierProvider<DashboardMenuProvider>(
          create: (_) => DashboardMenuProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ObscureProvider(),
        )    , ChangeNotifierProvider(
          create: (_) => AllWarrantyProvider(),
        ),
        ChangeNotifierProvider<NotificationProvider>(
          create: (_) => NotificationProvider(),
        ),
        ChangeNotifierProvider<UserProfileProvider>(
          create: (_) => UserProfileProvider(),
        ),
      ],
      child: ScreenUtilInit(
          designSize: const Size(deviceWidth, deviceHeight),
          minTextAdapt: true,
          builder: (context, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Dashboard',
              theme: ThemeData(
                scaffoldBackgroundColor: Colors.white,

                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                  backgroundColor: Colors.white,
                  selectedItemColor: Color(0xFFE11E1B),
                  unselectedItemColor: Colors.grey,
                  showUnselectedLabels: false,
                  showSelectedLabels: false,
                  // Dark background color
                  type: BottomNavigationBarType.fixed,
                  selectedLabelStyle: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors
                        .grey, // Explicitly set grey for unselected labels
                  ),
                ),

                //  setting-up textTheme globally according to figma and use screen_util feature for responsiveness
                textTheme: TextTheme(
                  headlineLarge: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 48.sp,
                    //height: 45.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineMedium: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 24.sp,
                    //height: 40.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineSmall: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 20.sp,
                    //height: 30.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  titleLarge: GoogleFonts.inter(
                    fontSize: 18.sp,
                    //height: 30.h,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                  bodyLarge: GoogleFonts.inter(
                    fontSize: 16.sp,
                    //height: 22.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  bodyMedium: GoogleFonts.inter(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  bodySmall: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                  labelLarge: TextStyle(
                      fontFamily: 'Menseal',
                      fontSize: 10.sp,
                      // height: 11.h,
                      fontWeight: FontWeight.normal,
                      color: Colors.black),
                ),
              ),
              // home: AdminOverviewScreen(),
              home: LoginScreen(),
              // home: Logout(),
            );
          }),
    );
  }
}
