import 'package:battary_warranty_dashboard/view/UserProfile/user_details_screen.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/user_profile_screen.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<DashboardMenuProvider>();

    return Scaffold(
      body: provider.isUserDetailsScreen ? UserDetailsScreen() : UserProfileScreen(),
    );
  }
}
