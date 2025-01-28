import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';

class DataTableExample extends StatelessWidget {
  DataTableExample({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    // final currentPage = allWarrantyProvider.currentPage;
    // final totalPages = allWarrantyProvider.totalPages;
    // final paginatedData = allWarrantyProvider.paginatedData;

    return  Scaffold(
        // body: Padding(
        //   padding: const EdgeInsets.all(16.0),
        //   child: Column(
        //     children: [
        //       // Table with rows
        //       Table(
        //         columnWidths: const <int, TableColumnWidth>{
        //           0: FlexColumnWidth(1),
        //           1: FlexColumnWidth(2),
        //           2: FlexColumnWidth(2),
        //           3: FlexColumnWidth(1),
        //           4: FlexColumnWidth(1),
        //           5: FlexColumnWidth(1),
        //         },
        //         children: [
        //           // Table Header Row
        //           TableRow(
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(9),
        //               color: Colors.blue, // Background color for the header
        //             ),
        //             children: [
        //               _buildHeaderCell('Product Name'),
        //               _buildHeaderCell('Product Serial'),
        //               _buildHeaderCell('Issue Date'),
        //               _buildHeaderCell('Left Warranty'),
        //               _buildHeaderCell('Status'),
        //               _buildHeaderCell('Action'),
        //             ],
        //           ),
        //           // Dynamic Data Rows
        //           ...paginatedData.take(5).map((battery) {
        //             return _buildDataRow([
        //               battery["Product Name"] ?? '',
        //               battery["Serial Number"] ?? '',
        //               battery["Issue Date"] ?? '',
        //               battery["Warranty Left"] ?? '',
        //               battery["Status"] ?? '',
        //               Row(
        //                 children: [
        //                   IconButton(
        //                     icon: Icon(Icons.visibility_outlined, color: Color(0xFF4A4C56)),
        //                     onPressed: () {
        //                       // Add view functionality here
        //                     },
        //                   ),
        //                   IconButton(
        //                     icon: Icon(Icons.delete_forever_outlined, color: Color(0xFFEB3D4D)),
        //                     onPressed: () {
        //                       // Add delete functionality here
        //                     },
        //                   ),
        //                 ],
        //               ),
        //             ]);
        //           }),
        //         ],
        //       ),
        //       // Pagination controls
        //       Padding(
        //         padding: const EdgeInsets.symmetric(vertical: 10),
        //         child: Row(
        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //           children: [
        //             // Page navigation buttons
        //             Row(
        //               children: [
        //                 IconButton(
        //                   icon: const Icon(Icons.arrow_back_ios, size: 16),
        //                   onPressed: currentPage > 1
        //                       ? () {
        //                     allWarrantyProvider.setCurrentPage(currentPage - 1);
        //                   }
        //                       : null,
        //                 ),
        //                 Text('Page $currentPage of $totalPages'),
        //                 IconButton(
        //                   icon: const Icon(Icons.arrow_forward_ios, size: 16),
        //                   onPressed: currentPage < totalPages
        //                       ? () {
        //                     allWarrantyProvider.setCurrentPage(currentPage + 1);
        //                   }
        //                       : null,
        //                 ),
        //               ],
        //             ),
        //             // Items per page dropdown
        //             Row(
        //               children: [
        //                 Text(
        //                   "Showing ${(currentPage - 1) * allWarrantyProvider.itemsPerPage + 1} to ${((currentPage) * allWarrantyProvider.itemsPerPage).clamp(0, allWarrantyProvider.totalItems)} of ${allWarrantyProvider.totalItems} entries",
        //                   style: TextStyle(fontSize: 14),
        //                 ),
        //                 SizedBox(width: 10),
        //                 DropdownButton<int>(
        //                   value: allWarrantyProvider.itemsPerPage,
        //                   items: [5, 8, 10, 20]
        //                       .map((e) => DropdownMenuItem<int>(
        //                     value: e,
        //                     child: Text("Show ${e.toString()}"),
        //                   ))
        //                       .toList(),
        //                   onChanged: (value) {
        //                     allWarrantyProvider.setItemsPerPage(value!);
        //                   },
        //                 ),
        //               ],
        //             ),
        //           ],
        //         ),
        //       ),
        //     ],
        //   ),
        // ),

    );
  }

  // Header cell widget
  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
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
