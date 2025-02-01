import 'package:battary_warranty_dashboard/Utils/route_name.dart';
import 'package:battary_warranty_dashboard/services/notification_services.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/user_details_screen.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/user_profile_screen.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/user_info_tile.dart';
import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/admin_profile_screen.dart';
import 'package:battary_warranty_dashboard/view/dashboard/dashboard_battarydata_screen.dart';
import 'package:battary_warranty_dashboard/view/dashboard/dashboard_screen.dart';
import 'package:battary_warranty_dashboard/view/dashboard/dashboard_userdata_screen.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_screen.dart';
import 'package:battary_warranty_dashboard/view/logout/logout.dart';
import 'package:battary_warranty_dashboard/view/notification_screen.dart';
import 'package:battary_warranty_dashboard/view/splash_screen/splash_screen.dart';
import 'package:battary_warranty_dashboard/view/temp_tabbar/table_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/warranty_request_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/all_warranty_detail_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/warranty_managment_screen.dart';
import 'package:battary_warranty_dashboard/view_models/all_warranty_provider.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:battary_warranty_dashboard/view_models/datePicker_provider.dart';
import 'package:battary_warranty_dashboard/view_models/global_search_provider.dart';
import 'package:battary_warranty_dashboard/view_models/login_provider.dart';
import 'package:battary_warranty_dashboard/view_models/notification_provider.dart';
import 'package:battary_warranty_dashboard/view_models/obscure_provider.dart';
import 'package:battary_warranty_dashboard/view_models/registration_request_provider.dart';
import 'package:battary_warranty_dashboard/view_models/splash_screen_provider.dart';
import 'package:battary_warranty_dashboard/view_models/user_mangment_provider.dart';
import 'package:battary_warranty_dashboard/view_models/warrant_provider_tab_one.dart';
import 'package:battary_warranty_dashboard/view_models/usert_detail_provider.dart';
import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('user'); // Open the Hive box for login data

  // Ensure ScreenUtil is ready
  await ScreenUtil.ensureScreenSize();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions
        .currentPlatform, // Firebase options for the current platform
  );

  // FirebaseMessagingService messagingService = FirebaseMessagingService();
  // await messagingService.initialize();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  double deviceWidth = 1440.0;
  static const double deviceHeight = 1383.0;

  @override
  Widget build(BuildContext context) {
    // final demoDeviceHeight = MediaQuery.of(context).size.height;
    //  final demoDeviceWidth = MediaQuery.of(context).size.width;
    //  if(demoDeviceWidth < 600){
    //    deviceWidth = 375.0;
    //  }
    //  else{
    //    deviceWidth = 1440.0;
    //  }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LoginProvider>(
          create: (_) => LoginProvider(),
        ),
        ChangeNotifierProxyProvider<LoginProvider, SplashScreenProvider>(
          create: (_) => SplashScreenProvider(LoginProvider()),
          update: (_, loginProvider, splashScreenProvider) =>
              SplashScreenProvider(loginProvider),
        ),
        ChangeNotifierProvider<DashboardMenuProvider>(
          create: (_) => DashboardMenuProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ObscureProvider(),
        ),
        ChangeNotifierProxyProvider<LoginProvider, AllWarrantyProvider>(
          create: (_) => AllWarrantyProvider(LoginProvider()),
          update: (_, loginProvider, allWarrantyProvider) =>
              AllWarrantyProvider(loginProvider),
        ),

        ChangeNotifierProxyProvider<LoginProvider, NotificationProvider>(
          create: (_) => NotificationProvider(LoginProvider()),
          update: (_, loginProvider, notificationProvider) => NotificationProvider(loginProvider),
        ),
        ChangeNotifierProxyProvider<LoginProvider, WarrantProviderTabOne>(
          create: (_) => WarrantProviderTabOne(LoginProvider()),
          update: (_, loginProvider, warrantProviderTabOne) =>
              WarrantProviderTabOne(loginProvider),
        ),
        ChangeNotifierProxyProvider<LoginProvider, UsertDetailProvider>(
          create: (_) => UsertDetailProvider(LoginProvider()),
          update: (_, loginProvider, usertDetailProvider) =>
              UsertDetailProvider(loginProvider),
        ),
        ChangeNotifierProxyProvider<LoginProvider, RegistrationRequestProvider>(
          create: (_) => RegistrationRequestProvider(LoginProvider()),
          update: (_, loginProvider, uegistrationRequestProvider) =>
              RegistrationRequestProvider(loginProvider),
        ),
        ChangeNotifierProxyProvider<LoginProvider, WarentyRequestProvider>(
          create: (_) => WarentyRequestProvider(LoginProvider()),
          update: (_, loginProvider, warentyRequestProvider) =>
              WarentyRequestProvider(loginProvider),
        ),
        ChangeNotifierProxyProvider2<LoginProvider, DashboardMenuProvider,
            UserManagementProvider>(
          create: (_) =>
              UserManagementProvider(LoginProvider(), DashboardMenuProvider()),
          update: (_, loginProvider, dashboardMenuProvider,
                  userManagementProvider) =>
              UserManagementProvider(loginProvider, dashboardMenuProvider),
        ),
        ChangeNotifierProvider<GlobalSearchProvider>(
          create: (_) => GlobalSearchProvider(),
        ),
        ChangeNotifierProvider(create: (_) => DatepickerProvider())
      ],
      child: ScreenUtilInit(
          designSize: Size(deviceWidth, deviceHeight),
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
                    fontSize: 48,
                    //height: 45.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineMedium: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 24,
                    //height: 40.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineSmall: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 20,
                    //height: 30.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  titleLarge: GoogleFonts.inter(
                    fontSize: 18,
                    //height: 30.h,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                  bodyLarge: GoogleFonts.inter(
                    fontSize: 16,
                    //height: 22.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  bodyMedium: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  bodySmall: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                  labelLarge: TextStyle(
                      fontFamily: 'Menseal',
                      fontSize: 10,
                      // height: 11.h,
                      fontWeight: FontWeight.normal,
                      color: Colors.black),
                ),
              ),

              initialRoute: '/',
              routes: {
                '/': (context) => SplashScreen(),
                '/${RouteName.LoginScreen}': (context) => LoginScreen(),
                '/${RouteName.AdminOverviewScreen}': (context) =>
                    AdminOverviewScreen(),
                '/${RouteName.AdminProfileScreen}': (context) =>
                    AdminProfileScreen(),
                // '/${RouteName.AllWarrantyScreen} }': (context) =>
                //     AllWarrantyScreen(),
                '/${RouteName.DashboardBattarydataScreen}': (context) =>
                    DashboardBattarydataScreen(),
                '/${RouteName.DashboardScreen}': (context) => DashboardScreen(),
                '/${RouteName.DashboardUserdataScreen}': (context) =>
                    DashboardUserdataScreen(),
                '/${RouteName.DataTableExample}': (context) =>
                    DataTableExample(),
                '/${RouteName.NotificationScreen}': (context) =>
                    NotificationScreen(),
                '/${RouteName.UserDetailsScreen}': (context) =>
                    UserDetailsScreen(),
                '/${RouteName.UserInfoTile}': (context) => UserInfoTile(),
                '/${RouteName.UserProfileScreen}': (context) =>
                    UserProfileScreen(),
                '/${RouteName.WarrantyDetailScreen}': (context) =>
                    AllWarrantyDetailScreen(),
                '/${RouteName.WarrantyManagementScreen}': (context) =>
                    WarrantyManagmentScreen(),
              },

              // home: AdminOverviewScreen(),
              // home:
              // LoginScreen(),
              // home: Logout(),
            );
          }),
    );
  }
}
