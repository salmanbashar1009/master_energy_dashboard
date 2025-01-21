import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/widgets/menu_item.dart';
import 'package:flutter/cupertino.dart';

class DashboardMenuProvider with ChangeNotifier{

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  // Menu items data
  final List<MenuItem> _menuList = [
    MenuItem(imagePath: "assets/images/dashboard.png", title: "Home"),
    MenuItem(imagePath: "assets/images/user.png", title: "User Mangement"),
    MenuItem(imagePath: "assets/images/warratny.png", title: "Warranty"),
  ];

  List<MenuItem> get menuList => _menuList;

  final List<Widget> _screens = [
    Home(),
    UserManagement(),
    Warranty()
  ];

  List<Widget> get screens => _screens;

  void onTapMenuItem(int index){
    _selectedIndex = index;
    notifyListeners();
  }

}