import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nuts_activity_indicator/nuts_activity_indicator.dart';
import 'package:provider/provider.dart';

import '../../Utils/utils.dart';
import '../../view_models/splash_screen_provider.dart';
import '../admin_overview_screen.dart';
import '../login_page/login_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final splashScreenProvider = context.read<SplashScreenProvider>();

      try{
        bool isOnline = await Utils.checkOnlineOrOffline();

        if (isOnline) {
          try {
            await splashScreenProvider.checkIsUserLogin();
          } catch (error) {
            debugPrint("Error while check User Login or not, : $error");
          }
        } else {
          debugPrint("\nDevice is offline.\n");
          await Utils.exitFromAppDialogue(context);
        }

        await Future.delayed(
          const Duration(milliseconds: 400),
        );

        if (splashScreenProvider.isLoading == false) {
          if (splashScreenProvider.isLogIn == true) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      AdminOverviewScreen()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => LoginScreen(),
              ),
            );
          }
        }
      }catch(error){
        debugPrint("\nSplash screen login implement failed due to $error!\n");
      }

    });


  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 50,
          ),
          Center(
            child: Image.asset(
              "assets/splash_screen/vector.png",
              width: 200.w,
              height: 200.h,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(
            height: 100,
          ),
          NutsActivityIndicator(
            activeColor: Colors.black45,
            inactiveColor: Colors.white54,
            tickCount: 8,
            relativeWidth: 0.8,
            radius: 16,
            startRatio: 0.4,
            animationDuration: Duration(milliseconds: 800),
          ),
        ],
      ),
    );
  }
}