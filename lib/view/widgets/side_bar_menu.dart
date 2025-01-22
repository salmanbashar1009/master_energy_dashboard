import 'package:battary_warranty_dashboard/view/widgets/menu_item.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SideBarMenu extends StatelessWidget {
  final List<MenuItem> menuItems = [
    MenuItem(title: 'Dashbaord', imagePath: 'assets/images/dashboard.png'),
    MenuItem(title: 'User Management', imagePath: 'assets/images/user.png'),
    MenuItem(title: 'Warranty Management', imagePath: 'assets/images/warratny.png'),
  ];


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return Consumer<DashboardMenuProvider>(
          builder: (context, menuProvider, child) {
            final isSelected = menuProvider.selectedIndex == index;
            final isHovered = menuProvider.hoverIndex == index;
            final isActive = isSelected || isHovered;

            return InkWell(
              onTap: () {
                menuProvider.setSelectedIndex(index);
              },
              onHover: (isHovering){
                   if(isHovering){
                     menuProvider.setHoveredIndex(index);
                   }
              },
              hoverColor: Colors.transparent,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                child: ListTile(
                  leading: Image.asset(
                    menuItems[index].imagePath,
                    width: 24,
                    height: 24,
                    color: isSelected ||  isActive ? Color(0xFFE11E1B) : Color(0xFFDFE1E7),
                  ),
                  title: Text(
                    menuItems[index].title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1D1F2C),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                )
              ),
            );
          },
        );
      },
    );
  }
}