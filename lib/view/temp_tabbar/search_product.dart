import 'package:battary_warranty_dashboard/view/temp_tabbar/search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AllWarrantySearch extends StatelessWidget {
  const AllWarrantySearch({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<SearchProvider>();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search TextField
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              onChanged: (value) {
                allWarrantyProvider.setSearchQuery(value);
              },
              decoration: InputDecoration(
                hintText: "Search product",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),

          // Dropdown Filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: DropdownButton<String>(
              value: allWarrantyProvider.filterOptions.firstWhere(
                (option) =>
                    option ==
                    allWarrantyProvider.filterOptions.contains(
                        allWarrantyProvider.battaryData.first["Status"]),
                orElse: () => 'All',
              ),
              isExpanded: true,
              items: allWarrantyProvider.filterOptions.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  allWarrantyProvider.setFilter(value);
                }
              },
            ),
          ),
          SizedBox(height: 30),

          // Header Row
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: const Color(0xffE9E9EA),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("Product Name"),
                  Text("Serial Number"),
                  Text("Warranty Left"),
                  Text("Status"),
                  Text("Action"),
                ],
              ),
            ),
          ),

          // Warranty List
          Expanded(
            child: ListView.builder(
              itemCount: allWarrantyProvider.battaryData.length,
              itemBuilder: (context, index) {
                final battery = allWarrantyProvider.battaryData[index];

                return Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1.w,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(battery["Product Name"] ?? "N/A"),
                        Transform.translate(
                          offset: Offset(20, 0),
                          child: Text(battery["Serial Number"] ?? "N/A"),
                        ),
                        Transform.translate(
                          offset: Offset(30, 0),
                          child: Text("${battery["Warranty Left"]} months"),
                        ),
                        Transform.translate(
                          offset: Offset(30, 0),
                          child: Row(
                            children: [
                              ClipOval(
                                child: Container(
                                  height: 6,
                                  width: 6,
                                  decoration: BoxDecoration(
                                    color: battery["Status"] == "Active"
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                              ),
                              SizedBox(width: 7),
                              Text(battery["Status"] ?? "N/A"),
                            ],
                          ),
                        ),
                        Transform.translate(
                          offset: Offset(10, 0),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Navigate to detail screen or perform an action
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffE9E9EA),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(Icons.remove_red_eye, size: 15),
                                ),
                              ),
                              SizedBox(width: 5),
                              GestureDetector(
                                onTap: () {
                                  // Delete action
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffE9E9EA),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(Icons.delete,
                                      color: Colors.red, size: 15),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
