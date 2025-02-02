import 'package:battary_warranty_dashboard/view/warranty_management/registration_request_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/all_warrenty_request_screen.dart';
import 'package:battary_warranty_dashboard/view_models/registration_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/warrant_provider_tab_one.dart';
import '../../view_models/warenty_request_provider.dart';
import 'warranty_request_screen.dart';

class WarrantyManagmentScreen extends StatefulWidget {
  const WarrantyManagmentScreen({super.key});

  @override
  _WarrantyManagmentScreenState createState() =>
      _WarrantyManagmentScreenState();
}

class _WarrantyManagmentScreenState extends State<WarrantyManagmentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final registrationRequestProvider =
        context.watch<RegistrationRequestProvider>();
    final warrantProviderTabOne = context.watch<WarrantProviderTabOne>();
    final warentyRequestProvider = context.watch<WarentyRequestProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffF4F4F4),
      body: Column(
        children: [
          SizedBox(height: 34.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child:
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                  alignment: Alignment.topLeft,
                  width: MediaQuery.of(context).size.width * 0.27,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: const Color(0xffFFFFFF),
                  ),
                  child: TabBar(
                    onTap: (index) {
                      // Close search bar on tab change
                      context.read<WarrantProviderTabOne>().resetSearchBar();
                      context
                          .read<RegistrationRequestProvider>()
                          .resetSearchBar();
                      context.read<WarentyRequestProvider>().resetSearchBar();
                      // searchController.clear(); // Clear search text
                    },
                    controller: _tabController,
                    unselectedLabelColor: const Color(0xff070707),

                    dividerColor: Colors.transparent,
                    isScrollable: true,
                    indicatorPadding: const EdgeInsets.symmetric(
                        horizontal: -10, vertical: 3),
                    indicator: BoxDecoration(
                      color: const Color(0xff382F2C),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    labelColor: Colors.white,
                    tabs: const [
                      Tab(text: 'All Warranty'),
                      Tab(text: 'Registration Request'),
                      Tab(text: 'Warranty Request'),
                    ],
                    tabAlignment: TabAlignment.start,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (selectedIndex == 0) {
                      warrantProviderTabOne.toggleFilter();
                    } else if (selectedIndex == 1) {
                      registrationRequestProvider.toggleFilter();
                    } else {
                      warentyRequestProvider.toggleFilter();
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.only(
                        top: 10, bottom: 10, right: 24, left: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xffD8D6F8)),
                      borderRadius: BorderRadius.circular(99),
                      color: const Color(0xffFFFFFF),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/icons/filter.png',
                          height: 13,
                          width: 13,
                        ),
                        SizedBox(width: 6.w),
                        const Text("Filters"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16,),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                AllWarrentyRequestScreen(),
                RegistrationRequestScreen(),
                WarrantyRequestScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
