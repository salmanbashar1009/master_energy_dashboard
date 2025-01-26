import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/user_info_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/user_profile_provider.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();

    return Container(
      color: Color(0xFFECEFF3),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "User Details",
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: Color(0xFF1D1F2C), fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 16,
              ),
              UserInfoTile(),
              SizedBox(
                height: 32,
              ),

              // User's all battery list table
              Text(
                "All batteries",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(fontSize: 18, color: Color(0xFF1D1F2C)),
              ),
              SizedBox(
                height: 16,
              ),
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
                  // Display user info (Name and Email)
                  // TableRow(
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.only(
                  //       topLeft: Radius.circular(9),
                  //       topRight: Radius.circular(9),
                  //     ),
                  //     color:
                  //         Color(0xffF6F6FA), // Background color for the header
                  //   ),
                    // children: [
                    //   _buildHeaderCell(
                    //       'Name: ${userProfileProvider.singleUserData[0]['name']}'),
                    //   _buildHeaderCell(
                    //       'Email: ${userProfileProvider.singleUserData[0]['email']}'),
                    //   _buildHeaderCell(''), // Empty space for the table layout
                    //   _buildHeaderCell(''),
                    //   _buildHeaderCell(''),
                    //   _buildHeaderCell(''),
                    // ],
                  // ),

                  // Table Header Row for battery data
                  TableRow(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(9),
                        topRight: Radius.circular(9),
                      ),
                      color:
                          Color(0xffF6F6FA), // Background color for the header
                    ),
                    children: [
                      _buildHeaderCell('Product Name'),
                      _buildHeaderCell('Product Serial'),
                      _buildHeaderCell('Issue Date'),
                      _buildHeaderCell('Left Warranty'),
                      _buildHeaderCell('Status'),
                      _buildHeaderCell('Action'),
                    ],
                  ),

                  // Dynamic Data Rows for the battery data
                  ...userProfileProvider.singleUserData[0]['battary']
                      .map((battery) {
                    return _buildDataRow([
                      battery["Product Name"] ?? '',
                      battery["Serial Number"] ?? '',
                      battery["Issue Date"] ?? '',
                      battery["Warranty Left"] ?? '',
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              decoration: BoxDecoration(
                                color:  battery["Status"]== "Active" ? Colors.green : Colors.amberAccent,
                              ),
                              padding: const EdgeInsets.all(4.0), // Add padding if needed

                            ),
                          ),
                          SizedBox(width: 8.0),  // To add some space between the icon and text
                          Text(
                            battery["Status"] ?? '',
                            style: TextStyle(fontSize: 16),  // Customize the text style if needed
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Handle visibility action
                              Provider.of<DashboardMenuProvider>(context,
                                      listen: false)
                                  .setSelectedIndex(6);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                color: const Color(0xffF6F8FA),
                              ),
                              child: Icon(
                                Icons.visibility_outlined,
                                color: const Color(0xFF4A4C56),
                                size: 20.0,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          GestureDetector(
                            onTap: () {
                              // Use the index here
                              //allWarrantyProvider.deleteBattery(index);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7.0,vertical: 9),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                color: const Color(0xffF6F8FA),
                              ),
                              child: Image.asset('assets/icons/delete.png',width: 18.w,height: 22.h,),
                            ),
                          ),
                        ],
                      ),
                    ]);
                  }).toList(),
                ],
              ),
              SizedBox(
                height: 16,
              ),
              Text(
                "Requested for Warranty",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(fontSize: 18, color: Color(0xFF1D1F2C)),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                  width: double.infinity,
                  height: 226,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: CupertinoColors.white,
                      borderRadius: BorderRadius.circular(20)),
                  child: Table(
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
                          color: Color(0xffF6F6FA), // Background color for the header
                        ),
                        children: [
                          _buildHeaderCell('Product Name'),
                          _buildHeaderCell('Product Serial'),
                          _buildHeaderCell('Issue Date'),
                          _buildHeaderCell('Left Warranty'),
                          _buildHeaderCell('Status'),
                          _buildHeaderCell('Action'),
                        ],
                      ),

                      // Display a limited number of batteries (e.g., 3 batteries)
                      ...userProfileProvider.singleUserData[0]['battary']
                          .take(3)  // Limit the number of batteries to 3
                          .map((battery) {
                        return _buildDataRow([
                          battery["Product Name"] ?? '',
                          battery["Serial Number"] ?? '',
                          battery["Issue Date"] ?? '',
                          battery["Warranty Left"] ?? '',
                          Row(
                            children: [
                              ClipOval(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:  battery["Status"]== "Active" ? Colors.green : Colors.amberAccent,
                                  ),
                                  padding: const EdgeInsets.all(4.0), // Add padding if needed

                                ),
                              ),
                              SizedBox(width: 8.0),  // To add some space between the icon and text
                              Text(
                                battery["Status"] ?? '',
                                style: TextStyle(fontSize: 16),  // Customize the text style if needed
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Handle visibility action
                                  Provider.of<DashboardMenuProvider>(context, listen: false)
                                      .setSelectedIndex(6);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    color: const Color(0xffF6F8FA),
                                  ),
                                  child: Icon(
                                    Icons.visibility_outlined,
                                    color: const Color(0xFF4A4C56),
                                    size: 20.0,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () {
                                  // Use the index here
                                  //allWarrantyProvider.deleteBattery(index);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7.0,vertical: 9),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    color: const Color(0xffF6F8FA),
                                  ),
                                  child: Image.asset('assets/icons/delete.png',width: 18.w,height: 22.h,),
                                ),
                              ),
                            ],
                          ),
                        ]);
                      }).toList(),
                    ],
                  )
              ),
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
