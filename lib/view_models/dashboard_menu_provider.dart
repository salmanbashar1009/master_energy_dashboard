
import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:flutter/cupertino.dart';

class DashboardMenuProvider with ChangeNotifier {
  int _selectedIndex = 0;
  int? _hoverIndex ;

  int get selectedIndex => _selectedIndex;
  int? get hoverIndex => _hoverIndex;

  final List<Widget> _screens = [
    Home(),
    UserManagement(),
    Warranty()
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
