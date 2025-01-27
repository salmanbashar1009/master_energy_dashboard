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
    // final currentPage = allWarrantyProvider.currentPage;
    // final totalPages = allWarrantyProvider.totalPages;
    // final paginatedData = allWarrantyProvider.batteryData;
    final ScrollController verticalScroll = ScrollController();
    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: 20,
            ),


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
                                        Text(
                                          "Product Name",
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
                                        Text(
                                          "Product Serial",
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
            SizedBox(
              height: 40.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.only(left: 16,top: 16,bottom: 16),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Scrollbar(

                  thumbVisibility: true,
                  controller: verticalScroll,
                  child: SingleChildScrollView(
                    controller: verticalScroll,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 1000,
                      child: Column(
                        children: [
                          // Table with rows
                          Table(
                            columnWidths: const <int, TableColumnWidth>{
                              0: FlexColumnWidth(2), // Adjust column widths as needed
                              1: FlexColumnWidth(2),
                              2: FlexColumnWidth(2),
                              3: FlexColumnWidth(2),
                              4: FlexColumnWidth(1),
                              5: FlexColumnWidth(2),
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
                                  _buildHeaderCell('Serial Number'),
                                  _buildHeaderCell('Purchase Date'),
                                  _buildHeaderCell('Warranty Left'),
                                  _buildHeaderCell('Status'),
                                  _buildHeaderCell('Action'),
                                ],
                              ),
                              // Dynamic Data Rows
                              ...allWarrantyProvider.batteryModel.batteries!
                                  .map((battery) => _buildDataRow([
                                battery.name ?? 'N/A',
                                battery.serialNumber ?? 'N/A',
                                battery.purchaseDate ?? 'N/A',
                                battery.warrantyLeft != null
                                    ? '${battery.warrantyLeft?.month ?? 0} months, ${battery.warrantyLeft?.day ?? 0} days'
                                    : 'N/A',
                                Row(
                                  children: [
                                    ClipOval(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: battery.status == "Active"
                                              ? Colors.green
                                              : Colors.amberAccent,
                                        ),
                                        padding: const EdgeInsets.all(4.0),
                                      ),
                                    ),
                                    SizedBox(width: 8.0),
                                    Text(
                                      battery.status ?? 'Unknown',
                                        style: TextStyle(
                                            color: Color(0xff1D1F2C),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500)
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        // View details logic
                                        debugPrint('Viewing battery: ${battery.name}');
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(6),
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF6F8FA),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          Icons.visibility_outlined,
                                          color: Color(0xFF4A4C56),
                                          size: 20.0,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 8.0),
                                    GestureDetector(
                                      onTap: () {
                                        // Delete logic
                                        debugPrint('Deleting battery: ${battery.name}');
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(6),
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF6F8FA),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          Icons.delete,
                                          color: Colors.redAccent,
                                          size: 20.0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ]))
                                  .toList(),
                            ],
                          ),
                          // Pagination controls (if needed)
                          Transform.translate(
                            offset: Offset(0, 12),
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: GestureDetector(
                                onTap: () {
                                  Provider.of<DashboardMenuProvider>(context, listen: false)
                                      .setSelectedIndex(2);
                                },
                                child: Text(
                                  "view all",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                      fontSize: 12,
                                      color: Color(0xff777980),
                                      decoration: TextDecoration.underline),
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
            )
,
          ],
        ),
      ),
    );
  }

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
            style: TextStyle(
                color: Color(0xff1D1F2C),
                fontSize: 12,
                fontWeight: FontWeight.w500),
          ),
        );
      }).toList(),
    );
  }
}
