import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/user_profile_provider.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();
    final totalPages = userProfileProvider.totalPages;
    final totalItems = userProfileProvider.totalItems;
    final currentPage = userProfileProvider.currentPage;
    final paginatedData = userProfileProvider.paginatedData;

    return Scaffold(
      body: Column(
        children: [
          // Header Row
          Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'User Management',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 20.sp,
                    color: Color(0xff070707),
                    fontWeight: FontWeight.w800),
              )),

          SingleChildScrollView(
            child: Container(
              width: double.infinity,
              height: 600,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  ProductDetailsHeader(
                      text1: "User Name",
                      widget: Text("Action"),
                      text2: "E-mail",
                      text3: "Active Batteries",
                      text4: "Warranty Left"),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: userProfileProvider.paginatedData.length,
                      itemBuilder: (context, index) {
                        final user = paginatedData[index];
                        final batteries = user['battary'] as List;
                        final activeBatteries = batteries
                            .where((b) => b['Status'] == 'Active')
                            .length;
                        final inactiveBatteries = batteries
                            .where((b) => b['Status'] != 'Active')
                            .length;
                        return ProductDetails(
                            text1: user['name'],
                            text2: user['email'],
                            text3: "$activeBatteries",
                            text4: "$inactiveBatteries",
                            icon1: Icons.visibility_outlined,
                            iconColor1: Color(0xFF4A4C56),
                            icon2: Icons.delete_forever_outlined,
                            iconColor2: Color(0xFFEB3D4D), onTapView: () {  }, onTapDelete: () {  },);
                      },
                    ),
                  )
                ],
              ),
            ),
          ),

          // Pagination Controls
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Page navigation buttons
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12)),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          size: 9,
                        ),
                        onPressed: currentPage > 1
                            ? () {
                                userProfileProvider
                                    .setCurrentPage(currentPage - 1);
                              }
                            : null,
                      ),
                    ),
                    for (int i = 1; i <= totalPages; i++)
                      GestureDetector(
                        onTap: () {
                          userProfileProvider.setCurrentPage(i);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: currentPage == i
                                ? Color(0xffF8F8F8)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            i.toString(),
                            style: TextStyle(
                              color: currentPage == i
                                  ? Colors.black
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12)),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          size: 9,
                        ),
                        onPressed: currentPage < totalPages
                            ? () {
                                userProfileProvider
                                    .setCurrentPage(currentPage + 1);
                              }
                            : null,
                      ),
                    ),
                  ],
                ),

                // Showing range of items

                // Items per page dropdown
                Row(
                  children: [
                    Text(
                      "Showing ${(currentPage - 1) * userProfileProvider.itemsPerPage + 1} to ${((currentPage) * userProfileProvider.itemsPerPage).clamp(0, totalItems)} of $totalItems entries",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Color(0xff687588), fontSize: 12.sp),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    DropdownButton<int>(
                      value: userProfileProvider.itemsPerPage,
                      items: [5, 8, 10, 20]
                          .map((e) => DropdownMenuItem<int>(
                                value: e,
                                child: Text(
                                  "Show ${e.toString()}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: Color(0xff111827),
                                          fontSize: 12.sp),
                                ),
                              ))
                          .toList(),
                      onChanged: (value) {
                        userProfileProvider.setItemsPerPage(value!);
                      },
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
