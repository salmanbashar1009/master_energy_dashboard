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
    final userProfileProvider = context.watch<UserProfileProvider>();
    final currentPage = userProfileProvider.currentPage;
    final totalPages = userProfileProvider.totalPages;
    final paginatedData = userProfileProvider.paginatedData;
    final ScrollController verticalScrollController = ScrollController();
    final ScrollController horizontalScrollController = ScrollController();
    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(1.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                height: 20,
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Row(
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
                height: 40.h,
              ),
              // Table with rows
              Padding(
                padding: EdgeInsets.all(32),
                child: Container(
                  width: double.infinity,
                  //height: 250,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Scrollbar(
                    controller: verticalScrollController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: verticalScrollController,
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: 1000,
                        child: Column(
                          children: [
                            Table(
                              columnWidths: const <int, TableColumnWidth>{
                                0: FlexColumnWidth(1),
                                1: FlexColumnWidth(2),
                                2: FlexColumnWidth(2),
                                3: FlexColumnWidth(1),
                                4: FlexColumnWidth(1),
                                5: FlexColumnWidth(1),
                              },
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(9),
                                      topRight: Radius.circular(9),
                                    ),
                                    color: Color(0xffF6F6FA),
                                  ),
                                  children: [
                                    _buildHeaderCell('User Name'),
                                    _buildHeaderCell('E-Mail'),
                                    _buildHeaderCell('Active battery'),
                                    _buildHeaderCell('Warranty left'),
                                    _buildHeaderCell('Action'),
                                  ],
                                ),
                                // Dynamic Data Rows
                                ...paginatedData.asMap().entries.map((entry) {
                                  int index = entry.key; // Get the index
                                  var user = entry.value; // Get the user data

                                  final batteries = user['battary'] as List;
                                  final activeBatteries = batteries
                                      .where((b) => b['Status'] == 'Active')
                                      .length;

                                  return _buildDataRow([
                                    user["name"] ?? '',
                                    user["email"] ?? '',
                                    "$activeBatteries", // Active battery count
                                    "${user['battary'].length}", // Total batteries (for warranty left)
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            userProfileProvider
                                                .fetchSingleUserData(index);
                                            Provider.of<DashboardMenuProvider>(
                                                    context,
                                                    listen: false)
                                                .toggleIsUserDetailScreen(true);

                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(6),
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                                color: Color(0xFFF6F8FA),
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Icon(
                                              Icons.visibility_outlined,
                                              color: const Color(0xFF4A4C56),
                                              size: 20.0,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ]);
                                }),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Page navigation buttons
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.arrow_back_ios,
                                            size: 16),
                                        onPressed: currentPage > 1
                                            ? () {
                                                userProfileProvider
                                                    .setCurrentPage(
                                                        currentPage - 1);
                                              }
                                            : null,
                                      ),
                                      Text(' $currentPage ... $totalPages'),
                                      IconButton(
                                        icon: const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 16),
                                        onPressed: currentPage < totalPages
                                            ? () {
                                                userProfileProvider
                                                    .setCurrentPage(
                                                        currentPage + 1);
                                              }
                                            : null,
                                      ),
                                    ],
                                  ),
                                  // Items per page dropdown
                                  Row(
                                    children: [
                                      Text(
                                        "Showing ${(currentPage - 1) * userProfileProvider.itemsPerPage + 1} to ${((currentPage) * userProfileProvider.itemsPerPage).clamp(0, userProfileProvider.totalItems)} of ${userProfileProvider.totalItems} entries",
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xff687588)),
                                      ),
                                      SizedBox(width: 10),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Color(0xffD8D6F8)),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          color: const Color(0xffFFFFFF),
                                        ),
                                        child: SizedBox(
                                          height: 30,
                                          child: DropdownButton<int>(
                                            value: userProfileProvider
                                                .itemsPerPage,
                                            underline:
                                                SizedBox(), // Remove the default underline
                                            items: [5, 8, 15]
                                                .map((e) =>
                                                    DropdownMenuItem<int>(
                                                      value: e,
                                                      child: Text(
                                                        "Show  ${e.toString()}",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.copyWith(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900,
                                                              color: Color(
                                                                  0xff111827),
                                                            ),
                                                      ),
                                                    ))
                                                .toList(),
                                            onChanged: (value) {
                                              userProfileProvider
                                                  .setItemsPerPage(value!);
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Pagination controls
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
          fontSize: 12,
          color: Color(0xff1D1F2C),
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }

  // Build data row
  TableRow _buildDataRow(List<dynamic> cells) {
    return TableRow(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xffE9E6F5), width: 1),
        ),
      ),
      children: cells.map((cell) {
        if (cell is Row) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: cell,
          );
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            cell,
            textAlign: TextAlign.left,
            style: TextStyle(fontSize: 12, color: Color(0xff1D1F2C)),
          ),
        );
      }).toList(),
    );
  }
}
