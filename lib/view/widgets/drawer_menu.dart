import 'package:battary_warranty_dashboard/view/logout/logout.dart';
import 'package:battary_warranty_dashboard/view/widgets/side_bar_menu.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class DrawerMenu extends StatelessWidget {
   DrawerMenu({super.key});


  //logout logic call don't remove it when merge conflict occurs
  void showLogout(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Logout();
        });
  }

  ScrollController controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardMenuProvider>();

    return Padding(
      padding: EdgeInsets.only(left: 32, top: 32, right: 32),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 300),
        child: AnimatedContainer(
          color: Colors.white,
          width: provider.isSidebarSelected ? 40 : 300,
          duration: Duration(milliseconds: 300),
          child: provider.isSidebarSelected
              ? GestureDetector(

                  onTap: () {
                    provider.sidebarToggle();
                  },
                  child: Image.asset(

                    'assets/images/sidebar-open.png',
                    color: Color(0xFFE11E1B),
                    width: 32,
                    height: 32,
                  ),

                )
              : Scrollbar(
                  controller: controller,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: controller,
                    child: SizedBox(
                      width: 300,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 150,
                                height: 50,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(

                                        image: AssetImage(
                                            "assets/images/logo.png"))),
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () {
                                  provider.sidebarToggle();
                                },
                                child: Image.asset(
                                  'assets/images/sidebar-close.png',
                                  color: Color(0xFF382F2C),
                                  width: 32,
                                  height: 32,
                                ),
                              ),
                            ],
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
                ),

        ),
      ),
    );
  }
}
