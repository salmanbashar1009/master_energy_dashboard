import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/all_users_model.dart';
import 'dashboard_menu_provider.dart';
import 'login_provider.dart';

class UserManagementProvider extends ChangeNotifier {
  UserManagementProvider(this.loginProvider, this.dashboardMenuProvider) {
    fetchUserData();
  }
  final DashboardMenuProvider dashboardMenuProvider;
  LoginProvider loginProvider;

  AllUsersModel _allUsersModel = AllUsersModel();

  AllUsersModel get allUsersModel => _allUsersModel;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  String _nameFilter = '';
  String _emailFilter = '';

  String get nameFilter => _nameFilter;

  String get emailFilter => _emailFilter;

  bool _isFilterPress = false;

  bool get isFilterPress => _isFilterPress;

  int _currentPage = 1;
  int get currentPage => _currentPage;
  final int _itemsPerPage = 5;


  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
  if(dashboardMenuProvider.selectedIndex == 0  || dashboardMenuProvider.selectedIndex == 2 )
    {
      _isFilterPress =false;
    }
    notifyListeners();
  }
  void warrantyRequestDeleteByIndex(int id) {
    if (_allUsersModel.warranties != null) {
      _allUsersModel.warranties!.removeWhere((battery) => battery.id == id);
      notifyListeners();
    }
  }
  void setNameFilter(String value) {
    _nameFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }

  void setEmailFilter(String value) {
    _emailFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }
  void updateNameFilter(String value) {
    _nameFilter = value.toLowerCase();
    _currentPage = 1; // Reset pagination when filtering
    notifyListeners();
  }
  void updateEmailFilter(String value) {
    _emailFilter = value;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }
  void clearFilters() {
    _nameFilter = '';
    _emailFilter = '';
    nameController.clear();
    emailController.clear();
    _currentPage = 1;
    notifyListeners();
  }

  List<Users> get filteredUsers {
    if (_allUsersModel.users == null || _allUsersModel.users!.isEmpty) {
      return [];
    }

    return _allUsersModel.users!
        .where((user) =>
    (_nameFilter.isEmpty ||
        user.name?.toLowerCase().contains(_nameFilter) == true) &&
        (_emailFilter.isEmpty ||
            user.email?.toLowerCase().contains(_emailFilter) == true))
        .toList();
  }

  List<Users> get paginatedUsers {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;
    final filteredList = filteredUsers;

    return filteredList.sublist(
        startIndex,
        endIndex > filteredList.length ? filteredList.length : endIndex);
  }
  void globalSearchUserManagement(String searchText) {
    debugPrint("-------------------${searchText}");

    if (_allUsersModel.users != null && _allUsersModel.users!.isNotEmpty) {
      // Filter the paginatedUsers list
      _filteredUserList = paginatedUsers.where((user) {
        return user.name!.toLowerCase().contains(searchText.toLowerCase()) ||
            user.email!.toLowerCase().contains(searchText.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }

  int get totalPages => (filteredUsers.length / _itemsPerPage).ceil();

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
    debugPrint("\nUser token profile : \${loginProvider.userData?.token}\n");

    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.allUsers,
        token: loginProvider.userData?.token,
      );

      debugPrint("\nResponse Data all: \${response.responseData}\n");
      debugPrint("Status Code: \${response.statusCode}");

      if (response.isSuccess) {
        _allUsersModel = AllUsersModel.fromJson(response.responseData);
        debugPrint("\nAllUser Model Data: \${_allUsersModel.users}\n");


        _warrantyList = _allUsersModel.warranties ?? [];
        _filteredWarrantyList = _warrantyList ?? [];

        _userList = _allUsersModel.users ?? [];
        _filteredUserList = _userList ?? [];
        notifyListeners();
      } else {
        debugPrint(
            "\nFailed to fetch user data: \${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      debugPrint('Error Fetching User Data: $e');
    }
  }

  List<Map<String, dynamic>> _singleUserData = [];
  List<Map<String, dynamic>> get singleUserData => _singleUserData;

  void fetchSingleUserData(int id) {
    // Fetch the single user data based on the ID safely
    final _user = allUsersModel.users?.firstWhere((user) => user.id == id);

    if (_user != null) {
      // Update class-level `_singleUserData`
      _singleUserData = [_user.toJson()]; // Assuming `user` has a `toJson()` method
    } else {
      _singleUserData = []; // Clear if no user is found
    }

    debugPrint(" Single user data: ${_singleUserData.isNotEmpty ? _singleUserData[0]["name"] : "No User Found"}");
    debugPrint(" Single user email: ${_singleUserData.isNotEmpty ? _singleUserData[0]["email"] : "No Email"}");

    notifyListeners(); //  Notify UI about the change
  }

  List<Warranties>? _warrantyList;
  List<Warranties>? get warrantyList => _warrantyList;

  List<Warranties>? _filteredWarrantyList;
  List<Warranties>? get filteredWarrantyList => _filteredWarrantyList;

  void globalSearchWarranty(String searchText) {
    if (_warrantyList != null && _warrantyList!.isNotEmpty) {
      // Perform a case-insensitive search on the warranty list
      _filteredWarrantyList = _warrantyList!.where((warranty) {
        return warranty.batteryName?.toLowerCase().contains(searchText.toLowerCase()) == true ||
            warranty.serialNumber?.toLowerCase().contains(searchText.toLowerCase()) == true;
      }).toList();
    } else {
      // If the warranty list is null or empty, clear the filtered list
      _filteredWarrantyList = null;
    }

    notifyListeners();
  }

  List<Users>? _userList;
  List<Users>? get userList => _userList;

  List<Users>? _filteredUserList;
  List<Users>? get filteredUserList => _filteredUserList;

  void globalSearch( String searchText){

    if(_userList != null || _userList!.isNotEmpty){
      _filteredUserList = _userList!.where((user){
        return user.name!.contains(searchText)
            ||
        user.email!.contains(searchText);
      }).toList();
    }

notifyListeners();

  }

}
