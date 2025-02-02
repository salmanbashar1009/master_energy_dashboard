import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/registration_request_provider.dart';
import '../../view_models/warenty_request_provider.dart';

class WarrantyRequestScreen extends StatelessWidget {
  const WarrantyRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalController = ScrollController();
    final warentyRequestProvider = context.watch<WarentyRequestProvider>();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,

        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
          warentyRequestProvider.isFilterPress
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
                                    controller: warentyRequestProvider.batteryNameController,
                                    onChanged: warentyRequestProvider.updateBatteryFilter,
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: warentyRequestProvider.batteryNameFilter.isNotEmpty
                                          ? IconButton(icon: Icon(Icons.cancel), onPressed: warentyRequestProvider.clearFilters)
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
                                    controller: warentyRequestProvider.serialNumberController,
                                    onChanged: warentyRequestProvider.updateSerialFilter,
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: warentyRequestProvider.serialFilter.isNotEmpty
                                          ? IconButton(icon: Icon(Icons.cancel), onPressed: warentyRequestProvider.clearFilters)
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
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Scrollbar(
                  thumbVisibility: true,
                  controller:verticalController,
                  child: SingleChildScrollView(
                    controller: verticalController,
                    scrollDirection: Axis.horizontal,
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
                                //  _buildHeaderCell('Warranty Left'),
                                 // _buildHeaderCell('Status'),
                                  _buildHeaderCell('Action'),
                                ],
                              ),
                              // Check if batteries are available

                              ...warentyRequestProvider.paginatedWarranties.map((warranty) {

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
                                      child: Center(child: Text(warranty.battery?.name ?? 'N/A', style: TextStyle(fontSize: 12))),
                                    ),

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
                                      child: Center(child: Text("${warranty.battery?.purchaseDate}", style: TextStyle(fontSize: 12))),
                                    ),
                                    // Padding(
                                    //   padding: const EdgeInsets.all(8.0),
                                    //   child: Text("${warranty.battery?.warrantyLeft}", style: TextStyle(fontSize: 12)),
                                    // ),

                                    // Row(
                                    //   children: [
                                    //     ClipOval(
                                    //       child: Container(
                                    //         decoration: BoxDecoration(
                                    //           color: warranty.status == "Active"
                                    //               ? Colors.green
                                    //               : Colors.amberAccent,
                                    //         ),
                                    //         padding: const EdgeInsets.all(4.0),
                                    //       ),
                                    //     ),
                                    //     SizedBox(width: 8.0),
                                    //     Text("${warranty.status}",style: TextStyle(
                                    //         color: Color(0xff1D1F2C),
                                    //         fontSize: 10,fontWeight: FontWeight.w500
                                    //     ),),
                                    //   ],
                                    // ),
                                    Container(
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                        //  horizontal: 8.w,
                                      ),
                                      child: Center(
                                        child: OverflowBar(
                                          children: [
                                            // IconButton(
                                            //   onPressed: (){
                                            //     debugPrint("\n Warranty ID : ${warranty.id}\n");
                                            //
                                            //
                                            //     debugPrint("\n Warranty serial number : ${warranty.serialNumber}\n");
                                            //     warentyRequestProvider.warrantRequestDetail(warranty.id!);
                                            //
                                            //     Provider.of<DashboardMenuProvider>(
                                            //         context,listen: false
                                            //     ).setSelectedIndex(8);
                                            //   },
                                            //   icon: Icon(Icons.visibility_outlined),
                                            //   color: Color(0xFF4A4C56),
                                            //
                                            // ),

                                            GestureDetector(
                                              onTap: (){
                                                debugPrint("\n Warranty ID : ${warranty.id}\n");


                                                debugPrint("\n Warranty serial number : ${warranty.serialNumber}\n");
                                                warentyRequestProvider.warrantRequestDetail(warranty.id!);

                                                Provider.of<DashboardMenuProvider>(
                                                    context,listen: false
                                                ).setSelectedIndex(8);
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

                                            // IconButton(
                                            //   onPressed: (){
                                            //     warentyRequestProvider.warrantyRequestDeleteByIndex(warranty.id!);
                                            //   },
                                            //  icon: Icon( Icons.delete),
                                            //   color: Colors.redAccent,
                                            // ),

                                            GestureDetector(
                                              onTap: (){
                                                warentyRequestProvider.warrantyRequestDeleteByIndex(warranty.id!);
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
                        warentyRequestProvider.paginatedWarranties.length >10 ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Page ${warentyRequestProvider.currentPage} of ${warentyRequestProvider.totalPages}"),
                              Row(
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.arrow_back),
                                    onPressed: warentyRequestProvider.previousPage,
                                    disabledColor: Colors.grey,
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.arrow_forward),
                                    onPressed: warentyRequestProvider.nextPage,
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
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Build Header Cell Widget
  Widget _buildHeaderCell(String text) {
    return Container(
      width: 120,
      padding: EdgeInsets.all(8.0),
      child: Center(
        child: Text(
          text,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.left,
        ),
      ),
    );
  }

  // Build Data Cell Widget
  Widget _buildDataCell(String text) {
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.sp,
          color: const Color(0xff1D1F2C),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
