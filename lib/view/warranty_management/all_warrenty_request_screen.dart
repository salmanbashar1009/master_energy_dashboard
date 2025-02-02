import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/all_warranty_provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/warrant_provider_tab_one.dart';
import '../../view_models/usert_detail_provider.dart';

class AllWarrentyRequestScreen extends StatelessWidget {
  const AllWarrentyRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalControiller = ScrollController();
    final warrantProviderTabOne = Provider.of<WarrantProviderTabOne>(context);


    final allUsersModel = warrantProviderTabOne.allUsersModel;
    final warranty = allUsersModel.warranties ?? [];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(height: 16.h,),
          warrantProviderTabOne.isFilterPress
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
                                  "Battery Name",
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
                                    // controller: warrantProviderTabOne.batteryNameController,
                                    // onChanged: warrantProviderTabOne.updateBatteryFilter,
                                    controller:context.read<WarrantProviderTabOne>().batteryNameController,
                                    onChanged:(value){context.read<WarrantProviderTabOne>().globalSearchAllWarranty(context.read<WarrantProviderTabOne>().batteryNameController.text);},
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: warrantProviderTabOne.batteryNameFilter.isNotEmpty
                                          ? IconButton(icon: Icon(Icons.cancel), onPressed: warrantProviderTabOne.clearFilters)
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
                                  "Serial Number",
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
                                    // controller: warrantProviderTabOne.serialNumberController,
                                    // onChanged: warrantProviderTabOne.updateSerialFilter,
                                    controller:context.read<WarrantProviderTabOne>().serialNumberController,
                                    onChanged:(value){context.read<WarrantProviderTabOne>().globalSearchAllWarranty(context.read<WarrantProviderTabOne>().serialNumberController.text);},
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: warrantProviderTabOne.serialFilter.isNotEmpty
                                          ? IconButton(icon: Icon(Icons.cancel), onPressed: warrantProviderTabOne.clearFilters)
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
      
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SizedBox(
                width: 978,
                child: Column(
                  children: [
                    Table(
                      columnWidths: const <int, TableColumnWidth>{
                        0: FlexColumnWidth(2), // Adjust column widths as needed
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                        4: FlexColumnWidth(2),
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
                            _buildHeaderCell('Serial Number'),
                            _buildHeaderCell('Purchase Date'),
                            _buildHeaderCell('Warranty Left'),
                            _buildHeaderCell('Status'),
                            _buildHeaderCell('Action'),
                          ],
                        ),
                        // Check if batteries are available
                        ...?warrantProviderTabOne.filteredWarrantyList?.map((warranty) {
                          
                          return TableRow(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Color(0xffE9E6F5), width: 1), // Add border
                              ),
                            ),
                            children: [
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(child: Text(warranty.serialNumber ?? 'N/A', style: TextStyle(fontSize: 12))),
                              ),
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(child: Text(warranty.serialNumber ?? 'N/A', style: TextStyle(fontSize: 12),),),
                              ),
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(child: Text("${warranty.requestDate}", style: TextStyle(fontSize: 12),),),
                              ),
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(child: Text("${warranty.requestDate}", style: TextStyle(fontSize: 12),),),
                              ),
                          
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ClipOval(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: warranty.status == "Active"
                                                ? Colors.green
                                                : Colors.amberAccent,
                                          ),
                                          padding: const EdgeInsets.all(4.0),
                                        ),
                                      ),
                                      SizedBox(width: 8.0),
                                      Text("${warranty.status}",style: TextStyle(
                                          color: Color(0xff1D1F2C),
                                          fontSize: 10,fontWeight: FontWeight.w500
                                      ),),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  //  horizontal: 8.w,
                                ),
                                child: Center(
                                  child: OverflowBar(
                                    children: [
                                      GestureDetector(
                                                             // await warranty.
                                                            // userProfileProvider.fetchSingleUserData(user.id!);
                                        onTap: () {
                                          debugPrint("\n\n id warranty ${warranty.id}");
                                          warrantProviderTabOne.warrantDetail(warranty.id!);
                                          Provider.of<DashboardMenuProvider>(
                                            context,
                                            listen: false,
                                          ).setSelectedIndex(5);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF6F8FA),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Image.asset(
                                            "assets/images/view.png",
                                            fit: BoxFit.contain,
                                            width: 16,
                                            height: 16,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8.0),
                                      GestureDetector(
                                        onTap: () {
                                          warrantProviderTabOne.allWarrantyDeleteByIndex(warranty.id!) ;
                          
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF6F8FA),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Image.asset(
                                            "assets/images/delete.png",
                                            fit: BoxFit.contain,
                                            width: 16,
                                            height: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                    // Pagination controls (if needed)
                    SizedBox(height: 10),
                    warrantProviderTabOne.paginatedBatteries.length > 10 ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Page ${warrantProviderTabOne.currentPage} of ${warrantProviderTabOne.totalPages}"),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back),
                              onPressed: warrantProviderTabOne.previousPage,
                              disabledColor: Colors.grey,
                            ),
                            IconButton(
                              icon: Icon(Icons.arrow_forward),
                              onPressed: warrantProviderTabOne.nextPage,
                              disabledColor: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ):Text(""),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      width: 120,
      padding: EdgeInsets.all(8.0),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xff1D1F2C),
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.left,
        ),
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
