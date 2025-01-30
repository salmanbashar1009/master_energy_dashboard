import 'package:flutter/material.dart';

class GlobalSearchProvider extends ChangeNotifier {
  // User data
  late final List<Map<String, dynamic>> _userData = [
    {
      "name": "tasrif",
      "email": "tasrif@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-24",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
      ],
    },
    {
      "name": "sabbir",
      "email": "sabbir@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-28",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
      ],
    },
  ];

  // Battery data
  late List<Map<String, dynamic>> _battaryData = [
    {
      "Product Name": "Battery-1",
      "Serial Number": "EE-EE-LL-JJ",
      "Issue Date": "12-2-2024",
      "Warranty Left": "09",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-2",
      "Serial Number": "AA-BB-CC-DD",
      "Issue Date": "12-2-2024",
      "Warranty Left": "08",
      "Status": "Active",
      "Action": "Renew",
    },
  ];

  List<Map<String, dynamic>> _searchResults = [];

  List<Map<String, dynamic>> get searchResults => _searchResults;

  // Text editing controller for search
  TextEditingController searchController = TextEditingController();

  // Search function
  void searchData(String query) {
    final lowerQuery = query.toLowerCase();

    // Search in _userData
    final userMatches = _userData.where((user) {
      final nameMatches = user['name'].toLowerCase().contains(lowerQuery);
      final emailMatches = user['email'].toLowerCase().contains(lowerQuery);

      // Check battery details in user
      final batteryMatches =
          (user['battary'] as List<Map<String, dynamic>>).any((battery) {
        final productNameMatches =
            battery['Product Name'].toLowerCase().contains(lowerQuery);
        final serialNumberMatches =
            battery['Serial Number'].toLowerCase().contains(lowerQuery);
        return productNameMatches || serialNumberMatches;
      });

      return nameMatches || emailMatches || batteryMatches;
    }).toList();

    // Search in _battaryData
    final batteryMatches = _battaryData.where((battery) {
      final productNameMatches =
          battery['Product Name'].toLowerCase().contains(lowerQuery);
      final serialNumberMatches =
          battery['Serial Number'].toLowerCase().contains(lowerQuery);
      final statusMatches =
          battery['Status'].toLowerCase().contains(lowerQuery);
      final actionMatches =
          battery['Action'].toLowerCase().contains(lowerQuery);

      return productNameMatches ||
          serialNumberMatches ||
          statusMatches ||
          actionMatches;
    }).toList();

    // Combine results
    _searchResults = [...userMatches, ...batteryMatches];
    notifyListeners();
  }

  // Clear search results
  void clearSearchResults() {
    searchController.clear(); // Clear the text field
    _searchResults = [];
    notifyListeners();
  }
}
