import 'dart:math';

import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/all_users_model.dart';
import 'login_provider.dart';

class WarrantProviderTabOne extends ChangeNotifier {

  WarrantProviderTabOne(this.loginProvider) {
    fetchUserData();
  }
  LoginProvider loginProvider;



  Warranties? _warranty;
  Warranties? get warranty => _warranty;


  /// DELETE WARRANTY BY ID
  void allWarrantyDeleteByIndex(int id) {
    if (_allUsersModel.warranties != null) {
      _allUsersModel.warranties!.removeWhere((warranty) => warranty.id == id);
      notifyListeners();
    }
  }


  void warrantDetail(int id) {
    _warranty = allUsersModel.warranties?.firstWhere(
          (warrantyId) => warrantyId.id == id,

    );
debugPrint("\n${warranty.toString()}\n");

    debugPrint("Single warranty data : ${warranty?.serialNumber}   name ${warranty?.batteryName}");
     fetchUserData();
    notifyListeners();
  }

  AllUsersModel _allUsersModel=AllUsersModel();

  AllUsersModel get allUsersModel =>_allUsersModel;

  String _batteryNameFilter = '';
  String _serialFilter = '';

  String get batteryNameFilter => _batteryNameFilter;
  String get serialFilter => _serialFilter;

  bool _isFilterPress = false;
  bool get isFilterPress => _isFilterPress;
  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }
  void resetSearchBar() {
    _isFilterPress = false; // Automatically close search bar when switching tabs
    notifyListeners();
  }
  // Pagination Variables
  int _currentPage = 1;
  int get currentPage => _currentPage;
  final int _itemsPerPage = 10;

  // Controllers for TextFields
  TextEditingController batteryNameController = TextEditingController();
  TextEditingController serialNumberController = TextEditingController();

  // Toggle Filter UI


  // Set Battery Name Filter
  void setBatteryNameFilter(String value) {
    _batteryNameFilter = value.toLowerCase();
    _currentPage = 1; // Reset pagination when filtering
    notifyListeners();
  }

  // Set Serial Number Filter
  void setSerialFilter(String value) {
    _serialFilter = value.toLowerCase();
    _currentPage = 1; // Reset pagination when filtering
    notifyListeners();
  }
  void updateBatteryFilter(String value) {
    _batteryNameFilter = value;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  void updateSerialFilter(String value) {
    _serialFilter = value;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }
  // Clear all filters
  void clearFilters() {
    _batteryNameFilter = '';
    _serialFilter = '';
    batteryNameController.clear();
    serialNumberController.clear();
    _currentPage = 1; // Reset pagination
    notifyListeners();
  }

  // Get Filtered Battery Data
  List<Warranties> get filteredBatteries {
    if (_allUsersModel.warranties == null || _allUsersModel.warranties!.isEmpty) {
      return [];
    }

    return _allUsersModel.warranties!
        .map((warranty) => warranty)
        .where((battery) => battery != null)
        .where((battery) =>
    (_batteryNameFilter.isEmpty || battery.batteryName?.toLowerCase().contains(_batteryNameFilter) == true) &&
        (_serialFilter.isEmpty || battery.serialNumber?.toLowerCase().contains(_serialFilter) == true))
        .toList()
        .cast<Warranties>();
  }

  List<Warranties> get paginatedBatteries {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;
    final filteredList = filteredBatteries;

    return filteredList.sublist(
        startIndex, endIndex > filteredList.length ? filteredList.length : endIndex);
  }

  // Pagination Methods
  int get totalPages => (filteredBatteries.length / _itemsPerPage).ceil();

  void nextPage() {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }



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
  // TextEditingController nameController = TextEditingController();
  // TextEditingController emailController = TextEditingController();
  //
  // String _usernameFilter = '';
  // String _emailFilter = '';
  //
  // String get usernameFilter => _usernameFilter;
  // String get emailFilter => _emailFilter;
  //
  //
  // void setCurrentPage(int page) {
  //   _currentPage = page;
  //   notifyListeners();
  // }
  //
  // void setItemsPerPage(int items) {
  //   _currentPage = 1; // Reset to the first page
  //   notifyListeners();
  // }
  // void updateNameFilter(String value) {
  //   _usernameFilter = value;
  //   _currentPage = 1; // Reset to the first page
  //   notifyListeners();
  // }
  //
  // void updateEmailFilter(String value) {
  //   _emailFilter = value;
  //   _currentPage = 1; // Reset to the first page
  //   notifyListeners();
  // }
  // // Getters for paginated and filtered data
  // List<Map<String, dynamic>> get _filteredData {
  //   return _userData.where((user) {
  //     final matchesName = _usernameFilter.isEmpty ||
  //         user['name'].toLowerCase().contains(_usernameFilter.toLowerCase());
  //     final matchesEmail = _emailFilter.isEmpty ||
  //         user['email'].toLowerCase().contains(_emailFilter.toLowerCase());
  //     return matchesName && matchesEmail;
  //   }).toList();
  // }
  //
  // //user filter end
  //
  //
  //
  // // Filter variables
  //
  // // Getters for pagination
  // int get currentPage => _currentPage;
  // int get itemsPerPage => _itemsPerPage;
  // int get totalItems => _filteredData.length;
  //
  // // Getters for filter
  //
  //
  //
  //
  // List<Map<String, dynamic>> get paginatedData {
  //   return _filteredData
  //       .skip((_currentPage - 1) * _itemsPerPage)
  //       .take(_itemsPerPage)
  //       .toList();
  // }


}
