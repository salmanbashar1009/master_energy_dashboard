import 'package:flutter/cupertino.dart';

class SearchProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _battaryData = [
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
    {
      "Product Name": "Battery-5",
      "Serial Number": "NN-OO-PP-QQ",
      "Warranty Left": "05",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-6",
      "Serial Number": "RR-SS-TT-UU",
      "Warranty Left": "04",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-7",
      "Serial Number": "VV-WW-XX-YY",
      "Warranty Left": "03",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-8",
      "Serial Number": "ZZ-AA-BB-CC",
      "Warranty Left": "02",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-9",
      "Serial Number": "DD-EE-FF-GG",
      "Warranty Left": "01",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-10",
      "Serial Number": "HH-II-JJ-KK",
      "Warranty Left": "12",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-11",
      "Serial Number": "LL-MM-NN-OO",
      "Warranty Left": "11",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-12",
      "Serial Number": "PP-QQ-RR-SS",
      "Warranty Left": "10",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-13",
      "Serial Number": "TT-UU-VV-WW",
      "Warranty Left": "09",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-14",
      "Serial Number": "XX-YY-ZZ-AA",
      "Warranty Left": "08",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-15",
      "Serial Number": "BB-CC-DD-EE",
      "Warranty Left": "07",
      "Status": "Expired",
      "Action": "Contact Support",
    },
  ];

  String _searchQuery = '';



  // Method to update search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Method to add a new battery notification
  void addNotification(Map<String, dynamic> notification) {
    _battaryData.add(notification);
    notifyListeners();
  }

  String _selectedFilter = 'All';

  final List<String> _filterOptions = ['All', 'Active', 'Expired'];

  List<Map<String, dynamic>> get battaryData {
    return _battaryData.where((battery) {
      final matchesSearch = _searchQuery.isEmpty ||
          battery["Product Name"]
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          battery["Serial Number"]
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
      final matchesFilter = _selectedFilter == 'All' ||
          battery["Status"].toString() == _selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();
  }

  List<String> get filterOptions => _filterOptions;



  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }
}
