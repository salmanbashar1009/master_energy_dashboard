import 'package:flutter/cupertino.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfileProvider() {
    countTotalUser();
  }

  // User data
  late final List<Map<String, dynamic>> _userData = [
    {
      "name": "fardin",
      "email": "fardin@gmail.com",
      "battary": [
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
          "Status": "Expired",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Expired",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "siam",
      "email": "siam@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-5",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Expired",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-6",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-7",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-8",
          "Serial Number": "JJ-KK-LL-MM",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "robin",
      "email": "robit@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-9",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Expired",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-9",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Expired",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-10",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-11",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "patan",
      "email": "patan@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-12",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-13",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-14",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-15",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "tonmoi",
      "email": "tonmoi@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-16",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-17",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-18",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-19",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "maria",
      "email": "maria@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-20",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-21",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-22",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-23",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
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
        {
          "Product Name": "Battery-25",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-26",
          "Serial Number": "FF-GG-HH-II",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-27",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },
    {
      "name": "sabbir",
      "email": "shamim@gmail.com",
      "battary": [
        {
          "Product Name": "Battery-28",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-29",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-30",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-31",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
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
          "Product Name": "Battery-32",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-33",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-34",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-35",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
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
          "Product Name": "Battery-36",
          "Serial Number": "EE-EE-LL-JJ",
          "Issue Date": "12-2-2024",
          "Warranty Left": "09",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-37",
          "Serial Number": "AA-BB-CC-DD",
          "Issue Date": "12-2-2024",
          "Warranty Left": "08",
          "Status": "Active",
          "Action": "Renew",
        },
        {
          "Product Name": "Battery-38",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-39",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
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
        {
          "Product Name": "Battery-3",
          "Serial Number": "FF-GG-HH-II",
          "Issue Date": "12-2-2024",
          "Warranty Left": "07",
          "Status": "Expired",
          "Action": "Contact Support",
        },
        {
          "Product Name": "Battery-4",
          "Serial Number": "JJ-KK-LL-MM",
          "Issue Date": "12-2-2024",
          "Warranty Left": "06",
          "Status": "Active",
          "Action": "Renew",
        },
      ]
    },

    // Other user data goes here...
  ];

  //SINGLE user data
  List<Map<String, dynamic>> _singleUserData = [];

  List<Map<String, dynamic>> get singleUserData => _singleUserData;

  void fetchSingleUserData(int index) {
    if (index >= 0 && index < _userData.length) {
      _singleUserData = [_userData[index]];
      notifyListeners();
    }
  }

  //
  int _totalUser = 0;

  int get totalUser => _totalUser;

  void countTotalUser() {
    _totalUser = _userData.length;
    notifyListeners();
  }

  //
  bool _isFilterPress = false;
  bool get isFilterPress => _isFilterPress;

  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }
//

  // Pagination variables
  int _currentPage = 1;
  int _itemsPerPage = 5;

  // Filter variables
  String _usernameFilter = '';
  String _emailFilter = '';

  // Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  // Getters for pagination
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalPages => (_filteredData.length / _itemsPerPage).ceil();
  int get totalItems => _filteredData.length;

  // Getters for filter
  String get usernameFilter => _usernameFilter;
  String get emailFilter => _emailFilter;

  // Getters for paginated and filtered data
  List<Map<String, dynamic>> get _filteredData {
    return _userData.where((user) {
      final matchesName = _usernameFilter.isEmpty ||
          user['name'].toLowerCase().contains(_usernameFilter.toLowerCase());
      final matchesEmail = _emailFilter.isEmpty ||
          user['email'].toLowerCase().contains(_emailFilter.toLowerCase());
      return matchesName && matchesEmail;
    }).toList();
  }

  List<Map<String, dynamic>> get paginatedData {
    return _filteredData
        .skip((_currentPage - 1) * _itemsPerPage)
        .take(_itemsPerPage)
        .toList();
  }

  // Methods for pagination
  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void setItemsPerPage(int items) {
    _itemsPerPage = items;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  // Methods for filtering
  void updateNameFilter(String value) {
    _usernameFilter = value;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  void updateEmailFilter(String value) {
    _emailFilter = value;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  void clearFilters() {
    _usernameFilter = '';
    _emailFilter = '';
    nameController.clear();
    emailController.clear();
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  // Example function to demonstrate initial setup
}
