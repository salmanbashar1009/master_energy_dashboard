import 'package:battary_warranty_dashboard/view/widgets/custom_notification_icon.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:battary_warranty_dashboard/view_models/global_search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/user_mangment_provider.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final globalSearchProvider = context.watch<GlobalSearchProvider>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        MediaQuery.of(context).size.width >= 900
            ? SizedBox()
            : IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: Icon(
                  Icons.menu,
                  color: Colors.grey,
                )),
        MediaQuery.of(context).size.width < 600
            ? SizedBox(
                width: 16.h,
              )
            : Spacer(),
        Expanded(
          child: Container(

              // width: MediaQuery.of(context).size.width < 400 ? 200 : 300,
              height: 48,
              padding: EdgeInsets.only(left: 16, top: 8, right: 8, bottom: 8),
              decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFDFE1E7)),
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                children: [
                  MediaQuery.of(context).size.width > 375
                      ? Image.asset(
                          "assets/images/search.png",
                          width: 18,
                          height: 18,
                          fit: BoxFit.contain,
                        )
                      : SizedBox(),
                  Expanded(
                    child: Consumer<DashboardMenuProvider>(
                        builder: (context, dashboardMenuProvider, child) {
                      return TextFormField(
                        controller: context
                            .read<UserManagementProvider>()
                            .searchController, // Link the controller
                        onChanged: (value) {
                          if (dashboardMenuProvider.selectedIndex == 0) {
                            context.read<UserManagementProvider>().globalSearch(
                                context
                                    .read<UserManagementProvider>()
                                    .searchController
                                    .text);
                          }

                          if (dashboardMenuProvider.selectedIndex == 1) {
                            context
                                .read<UserManagementProvider>()
                                .globalSearchUserManagement(context
                                    .read<UserManagementProvider>()
                                    .searchController
                                    .text);
                          }

                          // globalSearchProvider.searchData(value); // Perform search
                        },
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 10),
                          hintText: "Search anything…",
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                  fontSize: 14,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              )),
        ),
        MediaQuery.of(context).size.width < 600
            ? SizedBox(
                width: 16.w,
              )
            : SizedBox(
                width: 20.w,
              ),
        FittedBox(child: CustomNotificationIcon()),
        SizedBox(
          width: 16.w,
        ),
        FittedBox(
          child: GestureDetector(
            onTap: () {
              Provider.of<DashboardMenuProvider>(context, listen: false)
                  .setSelectedIndex(4);
            },
            child: Container(
              width: 30,
              height: 30,
              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: Colors.black),
              child: Icon(
                Icons.person_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
