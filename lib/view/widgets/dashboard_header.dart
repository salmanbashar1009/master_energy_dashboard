import 'package:battary_warranty_dashboard/view/widgets/custom_notification_icon.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:battary_warranty_dashboard/view_models/global_search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/user_mangment_provider.dart';
import '../../view_models/warrant_provider_tab_one.dart';

class DashboardHeader extends StatefulWidget {
  const DashboardHeader({super.key});

  @override
  State<DashboardHeader> createState() => _DashboardHeaderState();
}

class _DashboardHeaderState extends State<DashboardHeader> {
  late TextEditingController _searchController;
  late DashboardMenuProvider _dashboardMenuProvider;

  @override
  void initState() {
    _searchController = TextEditingController();
    _searchController.clear();

    // Listen for changes in the selectedIndex
    _dashboardMenuProvider =
        Provider.of<DashboardMenuProvider>(context, listen: false);
    _dashboardMenuProvider.addListener(_onSelectedIndexChanged);

    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchController.clear();

    // Remove the listener when the widget is disposed
    _dashboardMenuProvider.removeListener(_onSelectedIndexChanged);
    super.dispose();
  }

  // Callback for when selectedIndex changes
  void _onSelectedIndexChanged() {
    // Clear the search field when the selectedIndex changes
    _searchController.clear();

    // Optionally, you can also clear the search results in the providers
    context.read<UserManagementProvider>().globalSearch('');
    context.read<UserManagementProvider>().globalSearchWarranty('');
    context.read<WarrantProviderTabOne>().globalSearchAllWarranty('');
  }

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
                ),
              ),
        MediaQuery.of(context).size.width < 600
            ? SizedBox(width: 16.h)
            : Spacer(),
        Expanded(
          child: Container(
            height: 48,
            padding: EdgeInsets.only(left: 16, top: 8, right: 8, bottom: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFDFE1E7)),
              borderRadius: BorderRadius.circular(10),
            ),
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
                        controller: _searchController,
                        onChanged: (value) {
                          if (dashboardMenuProvider.selectedIndex == 0) {
                            context
                                .read<UserManagementProvider>()
                                .globalSearch(value);
                            context
                                .read<UserManagementProvider>()
                                .globalSearchWarranty(value);
                          }

                          if (dashboardMenuProvider.selectedIndex == 1) {
                            context
                                .read<UserManagementProvider>()
                                .globalSearchUserManagement(value);
                          }

                          if (dashboardMenuProvider.selectedIndex == 2) {
                            context
                                .read<WarrantProviderTabOne>()
                                .globalSearchAllWarranty(value);
                          }
                        },
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 10),
                          hintText: "Search anything…",
                          hintStyle:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                  ),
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
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        MediaQuery.of(context).size.width < 600
            ? SizedBox(width: 16.w)
            : SizedBox(width: 20.w),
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
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black,
              ),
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
