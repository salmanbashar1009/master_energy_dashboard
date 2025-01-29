import 'package:battary_warranty_dashboard/view/warranty_management/registration_request_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/all_warranty_detail_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/all_warrenty_request_screen.dart';
import 'package:battary_warranty_dashboard/view_models/registration_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/registration_request_provider.dart';
import '../../view_models/user_mangment_provider.dart';
import '../../view_models/warrant_provider_tab_one.dart';
import '../../view_models/warenty_request_provider.dart';
import 'warranty_request_screen.dart';

class WarrantyManagmentScreen extends StatelessWidget {
  const WarrantyManagmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final registrationRequestProvider =
        context.watch<RegistrationRequestProvider>();
    final userProfileProvider = context.watch<WarrantProviderTabOne>();
    final warentyRequestProvider = context.watch<WarentyRequestProvider>();
    return
        // allWarrantyProvider.isDetailsShow
        //   ? WarrantyDetailScreen()
        //   :
        DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        backgroundColor: Color(0xffF4F4F4),
        body: Column(
          children: [
            SizedBox(height: 34.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                    alignment: Alignment.topLeft,
                    width: MediaQuery.of(context).size.width * 0.27,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(12.r), // Rounded corners
                      color: const Color(0xffFFFFFF),
                    ),
                    child: TabBar(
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
                      registrationRequestProvider.toggleFilter();
                      warentyRequestProvider.toggleFilter();
                      userProfileProvider.toggleFilter();
                    },
                    child: Container(
                      padding: EdgeInsets.only(
                          top: 10, bottom: 10, right: 24, left: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffD8D6F8)),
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
                          Text("Filters")
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  AllWarrentyRequestScreen(),
                  RegistrationRequestScreen(),
                  WarrantyRequestScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
