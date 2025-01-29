import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Dummy classes for demonstration. Replace these with your actual imports.
import '../../view_models/all_warranty_provider.dart';
import '../warranty_management/all_warranty_detail_screen.dart';
import '../warranty_management/warranty_managment_screen.dart';

class VerticalTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();

    return DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text('Vertical Tabs Example'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Row(
          children: [
            // Left Sidebar for Vertical Tabs
            Container(
              width: 150,
              color: Colors.blue.shade100,
              child: RotatedBox(
                quarterTurns: -1,
                child: TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.blue,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.black54,
                  indicatorWeight: 3,
                  tabs: [
                    RotatedBox(
                      quarterTurns: 1,
                      child: Tab(
                        child: Text(
                          "Warranty Management",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    RotatedBox(
                      quarterTurns: 1,
                      child: Tab(
                        child: Text(
                          "User Dashboard",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    RotatedBox(
                      quarterTurns: 1,
                      child: Tab(
                        child: Text(
                          "Settings",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Tab Views
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: Warranty Management
                  // allWarrantyProvider.isDetailsShow
                  //     ? WarrantyDetailScreen()
                  //     : WarrantyManagementScreen(),
                  // Tab 2: User Dashboard
                  Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Content for User Dashboard',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  // Tab 3: Settings
                  Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Content for Settings',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


