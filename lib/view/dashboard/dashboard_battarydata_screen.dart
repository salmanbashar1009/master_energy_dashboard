import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/all_warranty_provider.dart';

class DashboardBattarydataScreen extends StatelessWidget {
  const DashboardBattarydataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final currentPage = allWarrantyProvider.currentPage;
    final totalPages = allWarrantyProvider.totalPages;
    final paginatedData = allWarrantyProvider.batteryData;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(1.0),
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
                  // Dynamic Data Rows
                  ...paginatedData.take(2).map((battery) {
                    return _buildDataRow([
                      battery["Product Name"] ?? '',
                      battery["Serial Number"] ?? '',
                      battery["Issue Date"] ?? '',
                      battery["Warranty Left"] ?? '',
                      battery["Status"] ?? '',
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Add view functionality here
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    8.0), // Rounded corners
                                color:
                                    const Color(0xffF6F8FA), // Background color
                              ),
                              child: Icon(
                                Icons.visibility_outlined,
                                color: const Color(0xFF4A4C56), // Icon color
                                size: 20.0, // Icon size
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          GestureDetector(
                            onTap: () {
                              // Add view functionality here
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    8.0), // Rounded corners
                                color:
                                    const Color(0xffF6F8FA), // Background color
                              ),
                              child: Icon(
                                Icons.delete_forever,
                                color: Colors.red, // Icon color
                                size: 20.0, // Icon size
                              ),
                            ),
                          ),
                        ],
                      ),
                    ]);
                  }).toList(),
                ],
              ),
              // Pagination controls
              Transform.translate(
                offset: Offset(0, 12),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () {
                      allWarrantyProvider.viewAllPress();
                    },
                    child: Text(
                      "view all",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: Color(0xff777980),
                          decoration: TextDecoration.underline),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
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
          child: Text(cell,
              textAlign: TextAlign.left,
              style: TextStyle(color: Color(0xff1D1F2C), fontSize: 12.sp)),
        );
      }).toList(),
    );
  }
}
