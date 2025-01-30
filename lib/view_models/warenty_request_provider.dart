
import 'package:flutter/cupertino.dart';
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/waranty_request.dart';
import 'login_provider.dart';
import 'package:http/http.dart' as http;
class WarentyRequestProvider extends ChangeNotifier{

  LoginProvider loginProvider;

  WarentyRequestProvider(this.loginProvider) {
    fetchregisterrequestData();
  }
  int _id = 0;

  int get id => _id;

  Future<void> setId(int ID) async {
    _id = ID;
    debugPrint("\nid in setId: $ID\n");
    await fetchregisterrequestData();
    notifyListeners();
  }

  //




  WarentyRequestModel _warentyRequestModel = WarentyRequestModel();

  WarentyRequestModel get warentyRequestModel => _warentyRequestModel; // Getter to access data in the UI

  Warranties? _warranty;
  Warranties? get warranty => _warranty;

  List<Warranties> _warrantyList = [];
  Warranties? _selectedWarranty;

  List<Warranties> get warrantyList => _warrantyList;
  Warranties? get selectedWarranty => _selectedWarranty;


  void warrantRequestDetail(int id) {
    _warranty = _warrantyList.firstWhere(
          (warranty) => warranty.id == id,
      orElse: () => Warranties(), // Returns empty if not found
    );
    notifyListeners();
  }
  void warrantyRequestDeleteByIndex(int id) {
    if (_warentyRequestModel.warranties != null) {
      _warentyRequestModel.warranties!.removeWhere((battery) => battery.id == id);
      notifyListeners();
    }
  }

  String _batteryNameFilter = '';
  String _serialFilter = '';

  String get batteryNameFilter => _batteryNameFilter;
  String get serialFilter => _serialFilter;

  bool _isFilterPress = false;
  bool get isFilterPress => _isFilterPress;

  // Pagination Variables
  int _currentPage = 1;

  int get currentPage => _currentPage;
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
  List<Battery> get filteredBatteries {
    if (_warentyRequestModel.warranties == null || _warentyRequestModel.warranties!.isEmpty) {
      return [];
    }

    return _warentyRequestModel.warranties!
        .map((warranty) => warranty.battery)
        .where((battery) => battery != null)
        .where((battery) =>
    (_batteryNameFilter.isEmpty || battery!.name?.toLowerCase().contains(_batteryNameFilter) == true) &&
        (_serialFilter.isEmpty || battery!.serialNumber?.toLowerCase().contains(_serialFilter) == true))
        .toList()
        .cast<Battery>();
  }

  List<Battery> get paginatedBatteries {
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



  Future<void> warrantyRequstAccept(int id) async {
    try {
      // Define the API endpoint
      final url = Uri.parse('http://192.168.40.47:3000/warranty/approve/$id');

      // Define headers with Authorization token
      final headers = {
        'Authorization': ' ${loginProvider.userData?.token }',

      };

      // Make PATCH request
      final response = await http.patch(url, headers: headers);

      // Check if request was successful
      if (response.statusCode == 200) {
        print("✅ Request Accepted Successfully: accepted");
      } else {
        print(" Request Failed: ${response.statusCode} - ${response.body}");
      }
    } catch (err) {
      print("Error in requestAccept(): $err");
    }
  }

  Future<void> warrantyRequstReject(int id) async {
    try {
      // Define the API endpoint
      final url = Uri.parse('http://192.168.40.47:3000/warranty/reject/$id');

      // Define headers with Authorization token
      final headers = {
        'Authorization': ' ${loginProvider.userData?.token }',

      };

      // Make PATCH request
      final response = await http.patch(url, headers: headers);

      // Check if request was successful
      if (response.statusCode == 200) {
        print("✅ Request rejected Successfully: rejected");
      } else {
        print(" Request Failed: ${response.statusCode} - ${response.body}");
      }
    } catch (err) {
      print("Error in requestAccept(): $err");
    }
  }
  // Fetch Battery Data
  Future<void> fetchregisterrequestData() async {
    debugPrint("\nUser token : ${loginProvider.userData?.token}\n");

    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.warrantyRequest,
        token: loginProvider.userData?.token,
      );

      debugPrint("\n registered Data fetch: ${response.responseData}\n");
      debugPrint("Status Code Code: ${response.statusCode}");

      if (response.isSuccess) {
        _warentyRequestModel = WarentyRequestModel.fromJson(response.responseData);
        debugPrint("\n registered Data fetch after success: ${_warentyRequestModel.warranties?[0].serialNumber}\n");

        notifyListeners();
      } else {
        debugPrint("\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      debugPrint('Error Fetching Battery Data: $e');
    }
  }
}

