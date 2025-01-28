import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/user_profile_provider.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = Provider.of<UserProfileProvider>(context);
    final allUsersModel = userProfileProvider.allUsersModel;
    final users = allUsersModel.users ?? [];
    final currentPage = userProfileProvider.currentPage;
    final totalPages = userProfileProvider.totalPages;
    final paginatedData = userProfileProvider.paginatedData;
    final ScrollController verticalScrollController = ScrollController();
    final ScrollController horizontalScrollController = ScrollController();
    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(32.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("User Management",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 20,
                          color: Color(0xff070707),
                          fontWeight: FontWeight.w800)),
                  GestureDetector(
                    onTap: () {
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
                          Text(
                            "Filters",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color: Color(0xff1D1F2C), fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              userProfileProvider.isFilterPress
                  ? Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            // Filter container
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xffFFFFFF),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(34),
                                child: Row(
                                  children: [
                                    // Product Name Filter
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.1,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "User Name",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                    color: Color(0xff1D1F2C),
                                                    fontSize: 14),
                                          ),
                                          SizedBox(
                                            height: 23.h,
                                          ), // Label for Name
                                          SizedBox(
                                            child: TextField(
                                              controller: userProfileProvider
                                                  .nameController,
                                              onChanged: (value) {
                                                userProfileProvider
                                                    .updateNameFilter(
                                                        value); // Update name in the provider
                                              },
                                              decoration: InputDecoration(
                                                fillColor: Color(0xffFFFFFF),
                                                suffixIcon: userProfileProvider
                                                        .usernameFilter
                                                        .isNotEmpty
                                                    ? IconButton(
                                                        icon:
                                                            Icon(Icons.cancel),
                                                        onPressed: () {
                                                          userProfileProvider
                                                              .clearFilters(); // Clear name
                                                        },
                                                      )
                                                    : null,
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                        width: 10
                                            .w), // Spacing between name and email fields

                                    // Product Serial Filter (Email)
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.1,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [

                                          Text(
                                            "User Email",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                    color: Color(0xff1D1F2C),
                                                    fontSize: 14),
                                          ), // Label for Email
                                          SizedBox(
                                            height: 23.h,
                                          ), // Label for Name

                                          SizedBox(
                                            child: TextField(
                                              controller: userProfileProvider
                                                  .emailController,
                                              onChanged: (value) {
                                                userProfileProvider
                                                    .updateEmailFilter(
                                                        value); // Update email in the provider
                                              },
                                              decoration: InputDecoration(
                                                fillColor: Color(0xffFFFFFF),
                                                suffixIcon: userProfileProvider
                                                        .emailFilter.isNotEmpty
                                                    ? IconButton(
                                                        icon:
                                                            Icon(Icons.cancel),
                                                        onPressed: () {
                                                          userProfileProvider
                                                              .clearFilters(); // Clear email
                                                        },
                                                      )
                                                    : null,
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(

                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.r),
                                                  borderSide: BorderSide(
                                                      color: Color(0xffDFE1E7)),
                                                ),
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
                            SizedBox(width: 10.w),
                          ],
                        ),
                      ),
                    )
                  : Text(""),
              SizedBox(
                height: 18,
              ),
              // Table with rows
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Scrollbar(
              thumbVisibility: true,
              controller: verticalScrollController,
              child: SingleChildScrollView(
                controller: verticalScrollController,
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 1028,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          // Table with rows
                          Table(
                            columnWidths: const <int, TableColumnWidth>{
                              0: FlexColumnWidth(2),
                              1: FlexColumnWidth(2),
                              2: FlexColumnWidth(2),
                              3: FlexColumnWidth(2),
                              4: FlexColumnWidth(1),
                            },
                            children: [
                              // Table Header Row
                              TableRow(
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(9),
                                    topRight: Radius.circular(9),
                                  ),
                                  color: Color(0xffF6F6FA),
                                ),
                                children: [
                                  _buildHeaderCell('User Name'),
                                  _buildHeaderCell('E-Mail'),
                                  _buildHeaderCell('Active Battery'),
                                  _buildHeaderCell('Total Battery'),
                                  _buildHeaderCell('Action'),
                                ],
                              ),
                              // Dynamic Data Rows
                              ...users.map((user) {
                                final activeBatteries = user.activeBatteries ?? 0;
                                final totalBatteries = user.totalBatteries ?? 0;

                                return TableRow(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: Color(0xffE9E6F5), width: 1), // Add border
                                    ),
                                  ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(user.name ?? 'N/A', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(user.email ?? 'N/A', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('$activeBatteries', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('$totalBatteries', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              userProfileProvider.fetchSingleUserData(user.id!);
                                              Provider.of<DashboardMenuProvider>(
                                                context,
                                                listen: false,
                                              ).toggleIsUserDetailScreen(true);
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(6),
                                              width: 30,
                                              height: 30,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFF6F8FA),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: const Icon(
                                                Icons.visibility_outlined,
                                                color: Color(0xFF4A4C56),
                                                size: 20.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),

                            ],
                          ),
                          // Pagination controls (if needed)
                          Transform.translate(
                            offset: const Offset(0, 12),
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: GestureDetector(
                                onTap: () {
                                  // Logic for "view all" link
                                },
                                child: Text(
                                  "view all",
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 12,
                                    color: const Color(0xff777980),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
            ],
          ),
        ),
      ),
    );
  }

  // Header cell widget
  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: Color(0xff1D1F2C),
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }

}
