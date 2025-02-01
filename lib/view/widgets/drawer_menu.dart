import 'package:battary_warranty_dashboard/view/logout/logout.dart';
import 'package:battary_warranty_dashboard/view/widgets/side_bar_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  //logout logic call don't remove it when merge conflict occurs
  void showLogout(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Logout();
        });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 32, top: 32, right: 32),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 300),
        child: Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                      onTap: () {
                        Scaffold.of(context).openEndDrawer();
                      },
                      child: Icon(
                        Icons.chevron_left_rounded,
                        color: Colors.grey,
                      ))),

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
                  onTap: () => showLogout(context),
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
    );
  }
}
