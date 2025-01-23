import 'package:battary_warranty_dashboard/view/widgets/dashboard_header.dart';
import 'package:battary_warranty_dashboard/view/widgets/side_bar_menu.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AdminOverviewScreen extends StatelessWidget {
  const AdminOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = context.watch<DashboardMenuProvider>();
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 1440,
            maxHeight: 1080
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 32, top: 32, right: 32),
                child: SizedBox(
                  width: 353.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 150,
                        height: 50,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage("assets/images/logo.png"))),
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Text(
                        "Main Menu",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: const Color(0xFF777980)),
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      // Menu items
                      Expanded(
                        child: SideBarMenu(),
                      ),
                      Spacer(),
                      ListTile(
                          leading: SizedBox(
                              width: 24,
                              height: 24,
                              child: Image.asset(
                                "assets/images/logout.png",
                                fit: BoxFit.contain,
                              )),
                          title: Text(
                            "Logout",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(color: const Color(0xFF1F1F1F)),
                          ))
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(32.r),
                      child: DashboardHeader(),
                    ),
                    Expanded(
                      child: dashboardProvider.screens[
                          dashboardProvider.showNotificationContent
                              ? 4
                              : dashboardProvider.selectedIndex],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("home"),
    );
  }
}

class UserManagement extends StatelessWidget {
  const UserManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("User Management"),
    );
  }
}

class Warranty extends StatelessWidget {
  Warranty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Warranty"),
    );
  }
}
