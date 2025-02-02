import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/registration_request_provider.dart';

class RegistrationRequestScreen extends StatelessWidget {
  const RegistrationRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalController = ScrollController();
    final registrationRequestProvider =
        context.watch<RegistrationRequestProvider>();

    return RefreshIndicator(
      onRefresh: () async {
        await registrationRequestProvider.refreshData();
      },
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: 16.h,
            ),
            registrationRequestProvider.isFilterPress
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
                                            controller:
                                                registrationRequestProvider
                                                    .batteryNameController,
                                            onChanged:
                                                registrationRequestProvider
                                                    .updateBatteryFilter,
                                            decoration: InputDecoration(
                                              fillColor: Color(0xffFFFFFF),
                                              suffixIcon:
                                                  registrationRequestProvider
                                                          .batteryNameFilter
                                                          .isNotEmpty
                                                      ? IconButton(
                                                          icon: Icon(
                                                              Icons.cancel),
                                                          onPressed:
                                                              registrationRequestProvider
                                                                  .clearFilters)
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
                                            controller:
                                                registrationRequestProvider
                                                    .serialNumberController,
                                            onChanged:
                                                registrationRequestProvider
                                                    .updateSerialFilter,
                                            decoration: InputDecoration(
                                              fillColor: Color(0xffFFFFFF),
                                              suffixIcon:
                                                  registrationRequestProvider
                                                          .serialFilter
                                                          .isNotEmpty
                                                      ? IconButton(
                                                          icon: Icon(
                                                              Icons.cancel),
                                                          onPressed:
                                                              registrationRequestProvider
                                                                  .clearFilters)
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Scrollbar(
                  thumbVisibility: true,
                  controller: verticalController,
                  child: SingleChildScrollView(
                    controller: verticalController,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 978,
                      child: Column(
                        children: [
                          Table(
                            columnWidths: const <int, TableColumnWidth>{
                              0: FlexColumnWidth(2),
                              1: FlexColumnWidth(2),
                              2: FlexColumnWidth(2),
                              3: FlexColumnWidth(2),
                              4: FlexColumnWidth(2),
                              5: FlexColumnWidth(1),
                            },
                            children: [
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
                                  // _buildHeaderCell('Warranty Left'),
                                  // _buildHeaderCell('Status'),
                                  _buildHeaderCell('Action'),
                                ],
                              ),
                              ...registrationRequestProvider.paginatedBatteries
                                  .map((warranty) {
                                return TableRow(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Color(0xffE9E6F5),
                                          width: 1), // Add border
                                    ),
                                  ),
                                  children: [
                                    Container(
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                        //  horizontal: 8.w,
                                      ),
                                      child: Center(
                                        child: Text(warranty.name ?? 'N/A',
                                            style: TextStyle(fontSize: 12)),
                                      ),
                                    ),

                                    Container(
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                        //  horizontal: 8.w,
                                      ),
                                      child: Center(
                                        child: Text(
                                            warranty.serialNumber ?? 'N/A',
                                            style: TextStyle(fontSize: 12)),
                                      ),
                                    ),

                                    Container(
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                        //  horizontal: 8.w,
                                      ),
                                      child: Center(
                                        child: Text(
                                            warranty.purchaseDate ?? 'N/A',
                                            style: TextStyle(fontSize: 12)),
                                      ),
                                    ),

                                    // Padding(
                                    //   padding: EdgeInsets.symmetric(
                                    //       vertical: 12.h, horizontal: 8.w),
                                    //   child: Text(
                                    //       warranty.warrantyLeft.toString() ??
                                    //           'N/A',
                                    //       style: TextStyle(fontSize: 12)),
                                    // ),


                                    // Container(
                                    //   width: 120,
                                    //   padding: EdgeInsets.symmetric(
                                    //       vertical: 12.h, horizontal: 12.w),
                                    //
                                    //   child: Row(
                                    //     crossAxisAlignment:
                                    //         CrossAxisAlignment.center,
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.center,
                                    //     children: [
                                    //       ClipOval(
                                    //         child: Container(
                                    //           color: warranty.status == "Active"
                                    //               ? Colors.green
                                    //               : Colors.amberAccent,
                                    //           padding: EdgeInsets.all(4.0),
                                    //         ),
                                    //       ),
                                    //       SizedBox(width: 8.0.w),
                                    //       Text("${warranty.status}",
                                    //           style: TextStyle(
                                    //               fontSize: 10,
                                    //               fontWeight: FontWeight.w500,
                                    //           overflow: TextOverflow.ellipsis
                                    //           ),),
                                    //     ],
                                    //   ),
                                    // ),


                                    Container(
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16.h,
                                        //  horizontal: 8.w,
                                      ),
                                      child: Center(
                                        child: OverflowBar(
                                          //  crossAxisAlignment: CrossAxisAlignment.center,
                                          //  mainAxisAlignment: MainAxisAlignment.center,

                                          children: [
                                            // IconButton(
                                            //   icon: Icon(
                                            //    //   size: 30.r,
                                            //       Icons.visibility_outlined),
                                            //   onPressed: () {
                                            //     debugPrint("Data type of id: ${warranty.id.runtimeType}, Value: ${warranty.id}");
                                            //
                                            //     registrationRequestProvider
                                            //         .registrationWarrantyDetail(
                                            //             warranty.userId!);
                                            //     Provider.of<DashboardMenuProvider>(
                                            //             context,
                                            //             listen: false)
                                            //         .setSelectedIndex(7);
                                            //   },
                                            // ),

                                            GestureDetector(
                                              onTap: (){
                                                debugPrint("Data type of id: ${warranty.id.runtimeType}, Value: ${warranty.id}");

                                                registrationRequestProvider
                                                    .registrationWarrantyDetail(
                                                    warranty.userId!);
                                                Provider.of<DashboardMenuProvider>(
                                                    context,
                                                    listen: false)
                                                    .setSelectedIndex(7);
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

                                            // IconButton(
                                            //   icon: Icon(
                                            //     //  size: 30.r,
                                            //       Icons.delete,
                                            //       color: Colors.redAccent),
                                            //   onPressed: () {
                                            //     registrationRequestProvider
                                            //         .registrationDeleteByIndex(
                                            //             warranty.id!);
                                            //   },
                                            // ),

                                            SizedBox(width: 8,),
                                            GestureDetector(
                                              onTap: (){
                                                registrationRequestProvider
                                                    .registrationDeleteByIndex(
                                                    warranty.id!);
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
                          SizedBox(height: 10),
                          registrationRequestProvider
                                      .paginatedBatteries.length >
                                  10
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "Page ${registrationRequestProvider.currentPage} of ${registrationRequestProvider.totalPages}"),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.arrow_back),
                                          onPressed: registrationRequestProvider
                                              .previousPage,
                                          disabledColor: Colors.grey,
                                        ),
                                        IconButton(
                                          icon: Icon(Icons.arrow_forward),
                                          onPressed: registrationRequestProvider
                                              .nextPage,
                                          disabledColor: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              : Text(""),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          textAlign: TextAlign.left,
        ),
      ),
    );
  }

  Widget _buildDataCell(String text) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 12),
        textAlign: TextAlign.center,
      ),
    );
  }
}
