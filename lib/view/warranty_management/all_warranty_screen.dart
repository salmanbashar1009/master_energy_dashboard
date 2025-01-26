import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/dashboard_menu_provider.dart';

class AllWarrantyScreen extends StatelessWidget {
  const AllWarrantyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final currentPage = allWarrantyProvider.currentPage;
    final totalPages = allWarrantyProvider.totalPages;
    final paginatedData = allWarrantyProvider.batteryData;

    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(
            height: 20,
          ),
          allWarrantyProvider.isbackbuttonShow
              ? Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        GestureDetector(
                            onTap: () {
                              allWarrantyProvider.viewAllPress();
                            },
                            child: Icon(
                              Icons.arrow_back_ios,
                              color: Colors.black,
                              size: 14.sp,
                            )),
                        SizedBox(
                          width: 6.w,
                        ),
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                            text: "All Battery ",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontSize: 14.sp,
                                    color: Color(0xffA5A5AB),
                                    fontWeight: FontWeight.w600),
                          ),
                        ])),
                      ],
                    ),
                  ),
                )
              : Text(""),
          // Filter and Search Inputs
          allWarrantyProvider.isFilterPress
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffFFFFFF),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(34),
                            child: Row(
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.1,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Product Name"),
                                      SizedBox(
                                        child: TextField(
                                          controller: allWarrantyProvider
                                              .productNameController, // Bind controller to TextField
                                          onChanged: (value) {
                                            allWarrantyProvider
                                                .updateProductName(value);
                                          },
                                          decoration: InputDecoration(
                                            fillColor: Color(0xffFFFFFF),
                                            suffixIcon: allWarrantyProvider
                                                    .productName.isNotEmpty
                                                ? IconButton(
                                                    icon: Icon(Icons.cancel),
                                                    onPressed: () {
                                                      allWarrantyProvider
                                                          .clearProductName();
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
                                SizedBox(width: 10.w),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.1,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Product Serial"),
                                      SizedBox(
                                        child: TextField(
                                          controller: allWarrantyProvider
                                              .productSerialController, // Bind controller to TextField
                                          onChanged: (value) {
                                            allWarrantyProvider
                                                .updateProductSerial(value);
                                          },
                                          decoration: InputDecoration(
                                            fillColor: Color(0xffFFFFFF),
                                            suffixIcon: allWarrantyProvider
                                                    .productSerial.isNotEmpty
                                                ? IconButton(
                                                    icon: Icon(Icons.cancel),
                                                    onPressed: () {
                                                      allWarrantyProvider
                                                          .clearProductSerial();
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
                                )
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  // Table with rows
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
                          color: Color(
                              0xffF6F6FA), // Background color for the header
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
                      // Dynamic Data Rows
                      ...paginatedData.asMap().entries.map((entry) {
                        int index = entry.key; // Get the index
                        var battery = entry.value; // Get the battery data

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
                                    color: battery["Status"] == "Active"
                                        ? Colors.green
                                        : Colors.amberAccent,
                                  ),
                                  padding: const EdgeInsets.all(
                                      4.0), // Add padding if needed
                                ),
                              ),
                              SizedBox(
                                  width:
                                      8.0), // To add some space between the icon and text
                              Text(
                                battery["Status"] ?? '',
                                style: TextStyle(
                                    fontSize:
                                        16), // Customize the text style if needed
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                 allWarrantyProvider.setBattery(index);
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
                                  allWarrantyProvider.deleteBattery(index);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7.0, vertical: 9),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    color: const Color(0xffF6F8FA),
                                  ),
                                  child: Image.asset(
                                    'assets/icons/delete.png',
                                    width: 18.w,
                                    height: 22.h,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ]);
                      }),
                    ],
                  ),
                  // Pagination controls
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Page navigation buttons
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_back_ios, size: 16),
                              onPressed: currentPage > 1
                                  ? () {
                                      allWarrantyProvider
                                          .setCurrentPage(currentPage - 1);
                                    }
                                  : null,
                            ),
                            Text('Page $currentPage of $totalPages'),
                            IconButton(
                              icon:
                                  const Icon(Icons.arrow_forward_ios, size: 16),
                              onPressed: currentPage < totalPages
                                  ? () {
                                      allWarrantyProvider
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
                              "Showing ${(currentPage - 1) * allWarrantyProvider.itemsPerPage + 1} to ${((currentPage) * allWarrantyProvider.itemsPerPage).clamp(0, allWarrantyProvider.totalItems)} of ${allWarrantyProvider.totalItems} entries",
                              style: TextStyle(fontSize: 14),
                            ),
                            SizedBox(width: 10),
                            DropdownButton<int>(
                              value: allWarrantyProvider.itemsPerPage,
                              items: [
                                5,
                                8,
                              ]
                                  .map((e) => DropdownMenuItem<int>(
                                        value: e,
                                        child: Text("Show ${e.toString()}"),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                allWarrantyProvider.setItemsPerPage(value!);
                              },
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
        ],
      ),
    );
  }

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
            style: TextStyle(
              color: Color(0xff1D1F2C),
              fontSize: 12.sp,
            ),
          ),
        );
      }).toList(),
    );
  }
}
