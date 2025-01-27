import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/user_profile_provider.dart';

class DashboardUserdataScreen extends StatelessWidget {
  DashboardUserdataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();
    final currentPage = userProfileProvider.currentPage;
    final totalPages = userProfileProvider.totalPages;
    final paginatedData = userProfileProvider.paginatedData;
    final ScrollController verticalControiller = ScrollController();

    return Scaffold(
      body: Padding(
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
                          color: Color(0xffF6F6FA),
                        ),
                        children: [
                          _buildHeaderCell('User Name'),
                          _buildHeaderCell('E-Mail'),
                          _buildHeaderCell('Active battery'),
                          _buildHeaderCell('Warranty left'),
                          _buildHeaderCell('Action'),
                        ],
                      ),
                      // Dynamic Data Rows

                      ...paginatedData
                          .take(2) // Limit the number of entries to 2
                          .toList()
                          .asMap()
                          .entries
                          .map((entry) {
                        int index = entry.key; // Get the index
                        var user = entry.value; // Get the user data

                        final batteries = user['battary'] as List;
                        final activeBatteries = batteries
                            .where((b) => b['Status'] == 'Active')
                            .length;
                        final inactiveBatteries = batteries
                            .where((b) => b['Status'] != 'Active')
                            .length;

                        return _buildDataRow([
                          user["name"] ?? '',
                          user["email"] ?? '',
                          "$activeBatteries", // Active battery count
                          "${user['battary'].length}", // Total batteries (for warranty left)
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  userProfileProvider
                                      .fetchSingleUserData(index);
                                  Provider.of<DashboardMenuProvider>(context,
                                          listen: false)
                                      .toggleIsUserDetailScreen(true);
                                  Provider.of<DashboardMenuProvider>(context,
                                      listen: false)
                                      .setSelectedIndex(1);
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
                                    color:
                                        const Color(0xFF4A4C56), // Icon color
                                    size: 20.0, // Icon size
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ]);
                      }).toList()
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
                              .setSelectedIndex(1);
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
            style: TextStyle(
                fontSize: 12,
                color: Color(0xff1D1F2C),
                fontWeight: FontWeight.w500),
            cell,
            textAlign: TextAlign.left,
          ),
        );
      }).toList(),
    );
  }
}
