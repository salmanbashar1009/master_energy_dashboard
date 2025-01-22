import 'package:flutter/cupertino.dart';

class UserProfileProvider extends ChangeNotifier {

  UserProfileProvider(){
  countTotalUser();
}
  final List<Map<String, dynamic>> _userData = [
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


  int _totalUser =0;
  int get totalUser => _totalUser;

  void countTotalUser(){
    _totalUser=userData.length;
  }
  List<Map<String, dynamic>> get userData => _userData;

  void addNotification(Map<String, dynamic> notification) {
    _userData.add(notification);
    notifyListeners();
  }

}
