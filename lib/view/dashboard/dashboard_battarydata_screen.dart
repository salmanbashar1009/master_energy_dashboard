import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/all_warranty_provider.dart';
import '../../view_models/dashboard_menu_provider.dart';

class DashboardBattarydataScreen extends StatelessWidget {
  const DashboardBattarydataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalControiller = ScrollController();
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final currentPage = allWarrantyProvider.currentPage;
    final totalPages = allWarrantyProvider.totalPages;
    final paginatedData = allWarrantyProvider.batteryData;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(1.0),
          child: Scrollbar(
            thumbVisibility: true,
            controller: verticalControiller,
            child: SingleChildScrollView(
              controller: verticalControiller,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 1000,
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
                        ...paginatedData
                            .take(2)
                            .toList()
                            .asMap()
                            .entries
                            .map((entry) {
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
                                    // Use the index here
                                    allWarrantyProvider.setBattery(index);
                                    Provider.of<DashboardMenuProvider>(context,
                                            listen: false)
                                        .setSelectedIndex(6);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                        color: Color(0xFFF6F8FA),
                                        borderRadius: BorderRadius.circular(8)),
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
                                    padding: EdgeInsets.all(6),
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                        color: Color(0xFFF6F8FA),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Image.asset(
                                      'assets/icons/delete.png',
                                      width: 18,
                                      height: 22,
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
                            Provider.of<DashboardMenuProvider>(context,
                                    listen: false)
                                .setSelectedIndex(2);
                            // userProfileProvider.viewAllPress();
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
                    )
                  ],
                ),
              ),
            ),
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
          child: Text(cell,
              textAlign: TextAlign.left,
              style: TextStyle(
                  color: Color(0xff1D1F2C),
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        );
      }).toList(),
    );
  }
}
