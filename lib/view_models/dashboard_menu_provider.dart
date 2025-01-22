
import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:flutter/cupertino.dart';

import '../view/dashboard/dashboard_screen.dart';
import '../view/warranty_management/all_warranty_screen.dart';
import '../view/warranty_management/warranty_managment_screen.dart';
import 'all_warranty_provider.dart';

class DashboardMenuProvider with ChangeNotifier {
  int _selectedIndex = 0;
  int? _hoverIndex ;

  int get selectedIndex => _selectedIndex;
  int? get hoverIndex => _hoverIndex;

  final List<Widget> _screens = [
    DashboardScreen(),
    UserManagement(),
    WarrantyManagementScreen()
  ];


  List<Widget> get screens => _screens;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setHoveredIndex(int? index) {
    _hoverIndex = index;
    notifyListeners();
  }
}
