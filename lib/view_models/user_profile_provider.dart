import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/all_users_model.dart';
import 'login_provider.dart';

class UserProfileProvider extends ChangeNotifier {

  // User data
  late final List<Map<String, dynamic>> _userData = [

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
  UserProfileProvider(this.loginProvider) {
    fetchUserData();
  }
  LoginProvider loginProvider;

  AllUsersModel _allUsersModel=AllUsersModel();

  AllUsersModel get allUsersModel =>_allUsersModel;




  Future<void> fetchUserData() async {
    debugPrint("\nUser token profile : ${loginProvider.userData?.token}\n");

    try {
      // Make API call using NetworkCaller
      final response = await NetworkCaller().getRequest(
        AppUrls.allUsers,
        token: loginProvider.userData?.token,
      );

      debugPrint("\nResponse Data all: ${response.responseData}\n");
      debugPrint("Status Code: ${response.statusCode}");

      // Handle response success
      if (response.isSuccess) {
        // Parse response data into BatteryModel
        _allUsersModel = AllUsersModel.fromJson(response.responseData);
        debugPrint("\nAllUser Model Data: ${_allUsersModel.users}\n");

        notifyListeners(); // Notify listeners of data update
      } else {
        debugPrint("\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      // Log and handle any errors
      debugPrint('Error Fetching Battery Data: $e');
    }
  }
  //SINGLE user data
  List<Map<String, dynamic>> _singleUserData = [];

  List<Map<String, dynamic>> get singleUserData => _singleUserData;

  void fetchSingleUserData(int id) {
    // Fetch the single user data based on the ID
    final user = allUsersModel.users?.firstWhere(
          (user) => user.id == id,

    );

    if (user != null) {
      // Update _singleUserData with the user data
      _singleUserData = [user.toJson()]; // Assuming user has a `toJson()` method
    } else {
      _singleUserData = []; // Clear if no user is found
    }

    debugPrint("Single user data : ${_singleUserData[0]["name"]}");

    notifyListeners(); // Notify listeners about the change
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
