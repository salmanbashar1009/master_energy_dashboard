import 'package:battary_warranty_dashboard/model/all_users_model.dart';
import 'package:battary_warranty_dashboard/model/battery_model.dart';
import 'package:flutter/material.dart';

class GlobalSearchProvider extends ChangeNotifier {

  // final TextEditingController controller = TextEditingController();

  List<Users>? allUser = AllUsersModel().users;

  List<Users> filteredUser = [];

  void userFilter(){
    if (allUser != null) {
      filteredUser = List.from(allUser ?? []);
      notifyListeners();
    }
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      filteredUser = List.from(allUser ?? []);
    } else {
      filteredUser = (allUser ?? [])
          .where((user) => user.name!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }




}
