import 'package:battary_warranty_dashboard/view/warranty_management/warranty_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import 'all_warranty_screen.dart';

class WarrantyManagementScreen extends StatelessWidget {
  const WarrantyManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    return allWarrantyProvider.isDetailsShow ?WarrantyDetailScreen(): DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        body: Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 32.0),
            child: Column(

              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 34.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        alignment: Alignment.topLeft,
                        width: MediaQuery.of(context).size.width * 0.6,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(12.r), // Rounded corners

                          color: const Color(0xffE9E9EA),
                        ),
                        child: Expanded(
                          child: TabBar(
                            unselectedLabelColor: const Color(0xff070707),
                            dividerColor: Colors.transparent,
                            isScrollable: true,
                            indicatorPadding: const EdgeInsets.symmetric(
                              horizontal: -10,
                              vertical: 3,
                            ),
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
                      ),

                       GestureDetector(
                          onTap: (){
                            allWarrantyProvider.toggleFilter();
                          },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color(0xffE9E9EA)),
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
                      Center(
                          child:AllWarrantyScreen()),
                      const Center(child: AllWarrantyScreen()),
                      const Center(child: AllWarrantyScreen()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
