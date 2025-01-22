import 'package:battary_warranty_dashboard/view/logout/logout.dart';
import 'package:battary_warranty_dashboard/view/widgets/dashboard_header.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AdminOverviewScreen extends StatelessWidget {
  const AdminOverviewScreen({super.key});
  void showlogout(BuildContext, context) {
    showDialog(
      context: context,
      builder: (context) {
        return Logout();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dashboardrovider = context.watch<DashboardMenuProvider>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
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
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: dashboardrovider.menuList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                            onHover: (isHovering) {
                              dashboardrovider.onHover(index, isHovering);
                            },
                            hoverColor: Colors.transparent,
                            onTap: () {
                              dashboardrovider.onTapMenuItem(index);
                            },
                            child: dashboardrovider.menuList[index]);
                      },
                    ),
                  ),
                  Spacer(),
                  ListTile(
                      onTap: () => showlogout(BuildContext, context),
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
            Expanded(
              child: Column(
                children: [
                  DashboardHeader(),
                  Expanded(
                      child: dashboardrovider
                          .screens[dashboardrovider.selectedIndex]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Container(
// margin: const EdgeInsets.symmetric(
// horizontal: 8,
// vertical: 2,
// ),
// child: Material(
// color: Colors.transparent,
// borderRadius: BorderRadius.circular(8),
// child: InkWell(
// onTap: () {},
// borderRadius: BorderRadius.circular(8),
// child: Container(
// padding: const EdgeInsets.symmetric(
// horizontal: 16,
// vertical: 12,
// ),
// child: Row(
// mainAxisSize: MainAxisSize.min,
// children: [
// Icon(
// item['icon'],
// size: 24,
// color: Colors.grey[700],
// ),
// if (!isCollapsed) ...[
// const SizedBox(width: 16),
// Text(
// item['label'],
// style: TextStyle(
// fontSize: 16,
// color: Colors.grey[700],
// fontWeight: FontWeight.w500,
// ),
// ),
// ],
// ],
// ),
// ),
// ),
// ),
// );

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
