import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_models/user_profile_provider.dart';

class UserProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();
    final totalPages = userProfileProvider.totalPages;
    final totalItems = userProfileProvider.totalItems;
    final currentPage = userProfileProvider.currentPage;
    final paginatedData = userProfileProvider.paginatedData;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
      ),
      body: Column(
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xffE9E9EA),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("User Name"),
                  Text("E-mail"),
                  Text("Active Batteries"),
                  Text("Warranty Left"),
                  Text("Action"),
                ],
              ),
            ),
          ),

          // Paginated User Data
          Expanded(
            child: ListView.builder(
              itemCount: paginatedData.length,
              itemBuilder: (context, index) {
                final user = paginatedData[index];
                final batteries = user['battary'] as List;
                final activeBatteries =
                    batteries.where((b) => b['Status'] == 'Active').length;
                final inactiveBatteries =
                    batteries.where((b) => b['Status'] != 'Active').length;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(user['name'] ?? "N/A"),
                        Text(user['email'] ?? "N/A"),
                        Text("$activeBatteries"),
                        Text("$inactiveBatteries"),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Provider.of<DashboardMenuProvider>(context, listen: false)
                                    .setSelectedIndex(5);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: const Color(0xffE9E9EA),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.remove_red_eye, size: 15),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Pagination Controls
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Page navigation buttons
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: currentPage > 1
                          ? () {
                        userProfileProvider.setCurrentPage(currentPage - 1);
                      }
                          : null,
                    ),
                    for (int i = 1; i <= totalPages; i++)
                      GestureDetector(
                        onTap: () {
                          userProfileProvider.setCurrentPage(i);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: currentPage == i
                                ? Colors.blue
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            i.toString(),
                            style: TextStyle(
                              color: currentPage == i
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    IconButton(
                      icon: const Icon(Icons.arrow_forward_ios),
                      onPressed: currentPage < totalPages
                          ? () {
                        userProfileProvider.setCurrentPage(currentPage + 1);
                      }
                          : null,
                    ),
                  ],
                ),

                // Showing range of items
                Text(
                  "Showing ${(currentPage - 1) * userProfileProvider.itemsPerPage + 1} to ${((currentPage) * userProfileProvider.itemsPerPage).clamp(0, totalItems)} of $totalItems entries",
                ),

                // Items per page dropdown
                Row(
                  children: [
                    const Text("Show "),
                    DropdownButton<int>(
                      value: userProfileProvider.itemsPerPage,
                      items: [5, 8, 10, 20]
                          .map((e) => DropdownMenuItem<int>(
                        value: e,
                        child: Text(e.toString()),
                      ))
                          .toList(),
                      onChanged: (value) {
                        userProfileProvider.setItemsPerPage(value!);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
