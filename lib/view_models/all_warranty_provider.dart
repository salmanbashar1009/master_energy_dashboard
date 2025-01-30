import 'package:flutter/cupertino.dart';
import 'package:battary_warranty_dashboard/view_models/login_provider.dart';
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/battery_model.dart';

class AllWarrantyProvider extends ChangeNotifier {
  final LoginProvider loginProvider;

  AllWarrantyProvider(this.loginProvider) {
    fetchBatteryData();
  }

  // Battery Data Model
  BattaryModel _batteryModel = BattaryModel();
  BattaryModel get batteryModel => _batteryModel;

  // Search Filters
  String _batteryNameFilter = '';
  String _serialFilter = '';

  String get batteryNameFilter => _batteryNameFilter;
  String get serialFilter => _serialFilter;

  bool _isFilterPress = false;
  bool get isFilterPress => _isFilterPress;

  // Pagination Variables
  int _currentPage = 1;
  final int _itemsPerPage = 10;

  // Controllers for TextFields
  TextEditingController batteryNameController = TextEditingController();
  TextEditingController serialNumberController = TextEditingController();

  // Toggle Filter UI
  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }
  void resetSearchBar() {
    _isFilterPress = false; // Automatically close search bar when switching tabs
    notifyListeners();
  }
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
  List<Batteries> get filteredBatteries {
    if (_batteryModel.batteries == null || _batteryModel.batteries!.isEmpty) {
      return [];
    }

    return _batteryModel.batteries!.where((battery) {
      final matchesBatteryName = _batteryNameFilter.isEmpty ||
          (battery.name?.toLowerCase().contains(_batteryNameFilter) ?? false);

      final matchesSerial = _serialFilter.isEmpty ||
          (battery.serialNumber?.toLowerCase().contains(_serialFilter) ?? false);

      return matchesBatteryName && matchesSerial;
    }).toList();
  }

  // Get Paginated Battery Data
  List<Batteries> get paginatedBatteries {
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

  // Fetch Battery Data from API
  Future<void> fetchBatteryData() async {
    debugPrint("\nUser token: ${loginProvider.userData?.token}\n");

    try {
      // API Call
      final response = await NetworkCaller().getRequest(
        AppUrls.allwarrenty,
        token: loginProvider.userData?.token,
      );

      debugPrint("\nResponse Data: ${response.responseData}\n");
      debugPrint("Status Code: ${response.statusCode}");

      // Success Handling
      if (response.isSuccess) {
        _batteryModel = BattaryModel.fromJson(response.responseData);
        debugPrint("\nBattery Model Data: ${_batteryModel.toString()}\n");
        notifyListeners();
      } else {
        debugPrint("\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      debugPrint('Error Fetching Battery Data: $e');
    }
  }
}
