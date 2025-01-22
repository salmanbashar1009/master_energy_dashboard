
import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/notification_screen.dart';
import 'package:flutter/cupertino.dart';

class DashboardMenuProvider with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;


  final List<Widget> _screens = [
    Home(),
    UserManagement(),
  ];


  List<Widget> get screens => _screens;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

}
