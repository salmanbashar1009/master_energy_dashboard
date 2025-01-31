import 'package:battary_warranty_dashboard/view/UserProfile/user_details_screen.dart';
import 'package:battary_warranty_dashboard/view/admin_profile_screen.dart';
import 'package:battary_warranty_dashboard/view/dashboard/dashboard_screen.dart';
import 'package:battary_warranty_dashboard/view/notification_screen.dart';
import 'package:flutter/cupertino.dart';

import '../view/UserProfile/user_profile_screen.dart';
import '../view/warranty_management/warranty_detail_screen.dart';
import '../view/warranty_management/warranty_managment_screen.dart';

class DashboardMenuProvider with ChangeNotifier {
  int _selectedIndex = 0;
  int? _hoverIndex;
  bool _showNotificationContent = false;

  bool _isUserDetailsScreen = false;

  int get selectedIndex => _selectedIndex;
  int? get hoverIndex => _hoverIndex;
  bool get showNotificationContent => _showNotificationContent;
  bool get isUserDetailsScreen => _isUserDetailsScreen;

  final List<Widget> _screens = [
    DashboardScreen(),
    UserProfileScreen(),
    WarrantyManagementScreen(),
    NotificationScreen(),
    AdminProfileScreen(),
    UserDetailsScreen(),
    WarrantyDetailScreen(),
  ];

  List<Widget> get screens => _screens;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    _showNotificationContent = false;
    notifyListeners();
  }

  void toggleNotificationContent() {
    _showNotificationContent = !_showNotificationContent;
    notifyListeners();
  }

  void toggleIsUserDetailScreen() {
    _isUserDetailsScreen = !_isUserDetailsScreen;
    notifyListeners();
  }

  void setHoveredIndex(int? index) {
    _hoverIndex = index;
    notifyListeners();
  }
}
