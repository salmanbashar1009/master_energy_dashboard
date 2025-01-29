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
mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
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
                            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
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
                              if(warentyRequestProvider.warentyRequestModel.warranties != null)
                              ...warentyRequestProvider.warentyRequestModel.warranties!.map((warranty) {

                                return TableRow(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: Color(0xffE9E6F5), width: 1), // Add border
                                    ),
                                  ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Text(warranty.battery?.name ?? 'N/A', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Text(warranty.serialNumber ?? 'N/A', style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Text("${warranty.battery?.purchaseDate}", style: TextStyle(fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Text("${warranty.battery?.warrantyLeft?.day}", style: TextStyle(fontSize: 12)),
                                    ),

                                    Padding(
                                      padding:const EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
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
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
                                        children: [

                                          GestureDetector(
                                            onTap: () {
                                              warentyRequestProvider.warrantRequestDetail(warranty.id!);
                                              Provider.of<DashboardMenuProvider>(
                                                context,
                                                listen: false,
                                              ).setSelectedIndex(8);
                                            },
                                            child: Container(
                                                padding:
                                                const EdgeInsets.all(6),
                                                width: 30,
                                                height: 30,
                                                decoration: BoxDecoration(
                                                  color:
                                                  const Color(0xFFF6F8FA),
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      8),
                                                ),
                                                child: Image.asset(
                                                  "assets/images/view.png",
                                                  width: 16,
                                                  height: 16,
                                                )
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
                                                padding:
                                                const EdgeInsets.all(6),
                                                width: 30,
                                                height: 30,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                      0xFFF6F8FA),
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      8),
                                                ),
                                                child: Image.asset(
                                                  "assets/images/delete.png",
                                                  width: 16,
                                                  height: 16,
                                                )),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ],

                          ),
                          // Pagination controls (if needed)
                          Transform.translate(
                            offset: Offset(0, 12),
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: GestureDetector(
                                onTap: () {
                                  Provider.of<DashboardMenuProvider>(context,
                                      listen: false)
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
            ),
          )
        ],
      ),
    );
  }

  // Build Header Cell Widget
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
