import 'package:battary_warranty_dashboard/view/widgets/menu_item.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/warrant_provider_tab_one.dart';

class SideBarMenu extends StatelessWidget {
  final List<MenuItem> menuItems = [
    MenuItem(title: 'Dashbaord', imagePath: 'assets/images/dashboard.png'),
    MenuItem(title: 'User Management', imagePath: 'assets/images/user.png'),
    MenuItem(
        title: 'Warranty Management', imagePath: 'assets/images/warratny.png'),
  ];

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<WarrantProviderTabOne>();

    return ListView.builder(
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return Consumer<DashboardMenuProvider>(
          builder: (context, menuProvider, child) {
            final isSelected = menuProvider.selectedIndex == index;

            

            return GestureDetector(
              onTap: () {
                if (menuItems[index].title == 'User Management') {
                  //userProfileProvider.setUserManagementSelect(true);
                } else {
                  // userProfileProvider.setUserManagementSelect(false);
                }
                menuProvider.setSelectedIndex(index);
              },
              child: Container(
                  width: 200,
                  height: 56,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: isSelected ? Color(0xFFF6F8FA) : null,
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        menuItems[index].imagePath,
                        width: 24,
                        height: 24,
                        color:
                            isSelected  ? Color(0xFFE11E1B) : Color(0xFFDFE1E7),
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                          maxLines: 2,
                          menuItems[index].title,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1D1F2C),
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  )),
            );
          },
        );
      },
    );
  }
}
