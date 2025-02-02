import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_models/user_mangment_provider.dart';
import '../../view_models/warrant_provider_tab_one.dart';
import '../../view_models/usert_detail_provider.dart';

class DashboardUserdataScreen extends StatelessWidget {
  DashboardUserdataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userManagementProvider = Provider.of<UserManagementProvider>(context);
    final allUsersModel = userManagementProvider.allUsersModel;
    final usertDetailProvider = Provider.of<UsertDetailProvider>(context);
    final users = userManagementProvider.filteredUserList ?? [];
    final ScrollController verticalControiller = ScrollController();

    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 2, top: 16, bottom: 16),

        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Scrollbar(
          thumbVisibility: true,
          controller: verticalControiller,
          child: SingleChildScrollView(
            controller: verticalControiller,
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 978,

              child: Column(
                children: [
                  // Table with rows
                  Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    columnWidths: const <int, TableColumnWidth>{
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(2.5),
                      2: FlexColumnWidth(1.5),
                      3: FlexColumnWidth(1.5),
                      4: FlexColumnWidth(1),
                    },
                    children: [
                      // Table Header Row
                      TableRow(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(9),
                            topRight: Radius.circular(9),
                          ),
                          color: Color(0xffF6F6FA),
                        ),
                        children: [
                          _buildHeaderCell('User Name'),
                          _buildHeaderCell('E-Mail'),
                          _buildHeaderCell('Active Battery'),
                          _buildHeaderCell('Total Battery'),
                          _buildHeaderCell('Action'),
                        ],
                      ),
                      // Dynamic Data Rows
                      ...users.take(5).map((user) {
                        final activeBatteries = user.activeBatteries ?? 0;
                        final totalBatteries = user.totalBatteries ?? 0;

                        return TableRow(
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Color(0xffE9E6F5), width: 1), // Add border
                            ),

                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(user.name ?? 'N/A', style: TextStyle(fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(user.email ?? 'N/A', style: TextStyle(fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('$activeBatteries', style: TextStyle(fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('$totalBatteries', style: TextStyle(fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  GestureDetector(

                                    onTap: () async {
                                      await  usertDetailProvider.setId(user.id!);

                                      debugPrint("\nUser ID : ${user.id}");

                                      userManagementProvider.fetchSingleUserData(user.id!);

                                      // Provider.of<DashboardMenuProvider>(
                                      //   context,
                                      //   listen: false,
                                      // ).setSelectedIndex(1);

                                      Provider.of<DashboardMenuProvider>(context,listen: false).setSelectedIndex(1);
                                      Provider.of<DashboardMenuProvider>(context,listen: false).toggleIsUserDetailScreen(true);


                                      // Provider.of<DashboardMenuProvider>(
                                      //   context,
                                      //   listen: false,
                                      //
                                      // ).toggleIsUserDetailScreen(true);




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
                    offset: const Offset(0, 12),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: GestureDetector(
                        onTap: () {
                          Provider.of<DashboardMenuProvider>(context,
                              listen: false)
                              .setSelectedIndex(1);
                        },
                        child: Text(
                          "view all",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: const Color(0xff777980),
                            decoration: TextDecoration.underline,
                          ),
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
    );
  }

  // Header cell widget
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

}