import 'package:battary_warranty_dashboard/view/reject_warrenty/reject_warrenty.dart';
import 'package:battary_warranty_dashboard/view/widgets/dashboard_header.dart';
import 'package:battary_warranty_dashboard/view/widgets/drawer_menu.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AdminOverviewScreen extends StatelessWidget {
  AdminOverviewScreen({super.key});

  ScrollController _scrollController = ScrollController();

//you can delete this if u want.....
  void showreject(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return RejectWarrenty();
        });
  }

//=======================================================

//------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = context.watch<DashboardMenuProvider>();
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1440, maxHeight: 1080),
          child: Scrollbar(
            thumbVisibility: true,
            controller: _scrollController,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              controller: _scrollController,
              child: SizedBox(
                // width: dashboardProvider.isSidebarSelected ? 1150 : 1440
                width: 1440,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MediaQuery.of(context).size.width > 900
                        ? Stack(children: [
                          DrawerMenu(),
                      Positioned(
                        top: 40,
                        right: dashboardProvider.isSidebarSelected ? 0 : 40,

                        child: GestureDetector(
                          onTap: () {
                            dashboardProvider.sidebarToggle();
                          },
                          child: Image.asset(
                           dashboardProvider.isSidebarSelected ? 'assets/images/sidebar-open.png' : 'assets/images/sidebar-close.png'   ,
                            color: dashboardProvider.isSidebarSelected ? Color(0xFFE11E1B) : Color(0xFF382F2C)  ,
                            width: 32,
                            height: 32,
                          ),
                        ),
                      )
                    ])
                        : SizedBox(),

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
                            child: Center(
                              child: SizedBox(
                                height: double.infinity,
                                width: dashboardProvider.isSidebarSelected
                                    ? 1150
                                    : 1087,
                                child: dashboardProvider
                                    .screens[dashboardProvider.selectedIndex],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      drawer: Drawer(backgroundColor: Colors.white, child: DrawerMenu()),
    );
  }
}
