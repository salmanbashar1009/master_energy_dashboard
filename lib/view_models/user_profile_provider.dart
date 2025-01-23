import 'package:flutter/cupertino.dart';

class UserProfileProvider extends ChangeNotifier {

  UserProfileProvider(){
  countTotalUser();
}
  late List<Map<String, dynamic>> _userData = [
    {
      "name": "Shamim",
      "email": "shamim@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "wahab",
      "email": "wahab@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sohan",
      "email": "sohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "rohan",
      "email": "rohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "Hamid",
      "email": "hamid@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "reja",
      "email": "reja@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "Islam",
      "email": "islam@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "misty",
      "email": "misty@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },

    {
      "name": "badon",
      "email": "badon@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "wahab",
      "email": "wahab@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sohan",
      "email": "sohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "rohan",
      "email": "rohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },

    {
      "name": "Shamim",
      "email": "shamim@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "wahab",
      "email": "wahab@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sohan",
      "email": "sohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "rohan",
      "email": "rohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "Shamim",
      "email": "shamim@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "wahab",
      "email": "wahab@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sohan",
      "email": "sohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "rohan",
      "email": "rohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },

    {
      "name": "Shamim",
      "email": "shamim@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "wahab",
      "email": "wahab@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sohan",
      "email": "sohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "rohan",
      "email": "rohan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-1",
          "Serial Number": "EE-EE-LL-JJ",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-2",
          "Serial Number": "AA-BB-CC-DD",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },





  ];

  //view all click

  bool _pressViewAll =false;
  bool get pressViewALl => _pressViewAll;
   void viewAllPress(){
     _pressViewAll = !_pressViewAll;
     notifyListeners();
   }

  //view all click

  //user management pagination toggle


  bool _userManagementSelect =false;
  bool get userManagementSelect => _userManagementSelect;

  void paginationToggle(){
    _userManagementSelect = ! _userManagementSelect;
  }
  void setUserManagementSelect(bool value) {
    _userManagementSelect = value;
    notifyListeners();
  }

  //user management pagination toggle


  // List<Map<String, dynamic>> _userData = [];
  int _currentPage = 1;
  int _itemsPerPage = 8;

  // Getters
  List<Map<String, dynamic>> get userData => _userData;
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalPages => (_userData.length / _itemsPerPage).ceil();
  int get totalItems => _userData.length;

  // Setters
  void setUserData(List<Map<String, dynamic>> data) {
    _userData = data;
    notifyListeners();
  }

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void setItemsPerPage(int items) {
    _itemsPerPage = items;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  List<Map<String, dynamic>> get paginatedData {
    return _userData
        .skip((_currentPage - 1) * _itemsPerPage)
        .take(_itemsPerPage)
        .toList();
  }

  int _totalUser =0;
  int get totalUser => _totalUser;

  void countTotalUser(){
    _totalUser=userData.length;
  }
  // List<Map<String, dynamic>> get userData => _userData;

  void addNotification(Map<String, dynamic> notification) {
    _userData.add(notification);
    notifyListeners();
  }

}
