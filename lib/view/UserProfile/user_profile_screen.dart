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

    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(1.0),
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
                          fontSize: 20.sp,
                          color: Color(0xff070707),
                          fontWeight: FontWeight.w800)),
                  GestureDetector(
                    onTap: () {
                      userProfileProvider.toggleFilter();
                    },
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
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
            userProfileProvider.isFilterPress
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 26, vertical: 10),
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
                                    width:
                                        MediaQuery.of(context).size.width * 0.1,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("User Name"), // Label for Name
                                        SizedBox(
                                          child: TextField(
                                            controller: userProfileProvider
                                                .nameController,
                                            onChanged: (value) {
                                              userProfileProvider.updateNameFilter(
                                                  value); // Update name in the provider
                                            },
                                            decoration: InputDecoration(
                                              fillColor: Color(0xffFFFFFF),
                                              suffixIcon: userProfileProvider
                                                      .usernameFilter.isNotEmpty
                                                  ? IconButton(
                                                      icon: Icon(Icons.cancel),
                                                      onPressed: () {
                                                        userProfileProvider
                                                            .clearFilters(); // Clear name
                                                      },
                                                    )
                                                  : null,
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                                borderSide: BorderSide(
                                                    color: Color(0xffDFE1E7)),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                                borderSide: BorderSide(
                                                    color: Color(0xffDFE1E7)),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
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
                                    width:
                                        MediaQuery.of(context).size.width * 0.1,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("User Email"), // Label for Email
                                        SizedBox(
                                          child: TextField(
                                            controller: userProfileProvider
                                                .emailController,
                                            onChanged: (value) {
                                              userProfileProvider.updateEmailFilter(
                                                  value); // Update email in the provider
                                            },
                                            decoration: InputDecoration(
                                              fillColor: Color(0xffFFFFFF),
                                              suffixIcon: userProfileProvider
                                                      .emailFilter.isNotEmpty
                                                  ? IconButton(
                                                      icon: Icon(Icons.cancel),
                                                      onPressed: () {
                                                        userProfileProvider
                                                            .clearFilters(); // Clear email
                                                      },
                                                    )
                                                  : null,
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                                borderSide: BorderSide(
                                                    color: Color(0xffDFE1E7)),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                                borderSide: BorderSide(
                                                    color: Color(0xffDFE1E7)),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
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
            // Table with rows
            Padding(
              padding: EdgeInsets.all(32),
              child: Container(
                width: double.infinity,
                //height: 250,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20)),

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
                        // Table Header Row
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
                          final inactiveBatteries = batteries
                              .where((b) => b['Status'] != 'Active')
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
                                    userProfileProvider.fetchSingleUserData(index);
                                    Provider.of<DashboardMenuProvider>(context,
                                            listen: false)
                                        .setSelectedIndex(5);

                        
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          8.0), // Rounded corners
                                      color: const Color(
                                          0xffF6F8FA), // Background color
                                    ),
                                    child: Icon(
                                      Icons.visibility_outlined,
                                      color:
                                          const Color(0xFF4A4C56), // Icon color
                                      size: 20.0, // Icon size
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Page navigation buttons
                          Row(
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.arrow_back_ios, size: 16),
                                onPressed: currentPage > 1
                                    ? () {
                                        userProfileProvider
                                            .setCurrentPage(currentPage - 1);
                                      }
                                    : null,
                              ),
                              Text('Page $currentPage of $totalPages'),
                              IconButton(
                                icon: const Icon(Icons.arrow_forward_ios,
                                    size: 16),
                                onPressed: currentPage < totalPages
                                    ? () {
                                        userProfileProvider
                                            .setCurrentPage(currentPage + 1);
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
                                style: TextStyle(fontSize: 14),
                              ),
                              SizedBox(width: 10),
                              DropdownButton<int>(
                                value: userProfileProvider.itemsPerPage,
                                items: [5, 8,]
                                    .map((e) => DropdownMenuItem<int>(
                                          value: e,
                                          child: Text("Show ${e.toString()}"),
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
              ),
            ),

            // Pagination controls
          ],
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
          fontSize: 12.sp,
          color: Color(0xff1D1F2C),
          fontWeight: FontWeight.bold,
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
          bottom: BorderSide(color: Colors.grey, width: 1),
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
          ),
        );
      }).toList(),
    );
  }
}
