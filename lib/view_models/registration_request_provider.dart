import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/registerd_request_model.dart';
import 'login_provider.dart';

class RegistrationRequestProvider extends ChangeNotifier {
  LoginProvider loginProvider;

  RegisterdWarantyModel _registerdWarantyModel = RegisterdWarantyModel();

  RegisterdWarantyModel get registerdWarantyModel => _registerdWarantyModel;

  RegistrationRequestProvider(this.loginProvider) {
    fetchregisterrequestData();
  }

  Batteries? _batteries;
  Batteries? get battery => _batteries;

  void registrationWarrantyDetail(int id) {

    debugPrint("\n\n\n\n user ID :  ${id}");
    debugPrint("\n\n\n\n user ID data type :  ${id} (Type: ${id.runtimeType})");
    _batteries = registerdWarantyModel.batteries?.firstWhere(
          (warrantyId) => warrantyId.userId == id,


    );
    debugPrint("\n${battery.toString()}\n");

    debugPrint(
        "Single registrationwarrantDetail data : ${battery?.serialNumber}   name ${battery?.name}");
    fetchregisterrequestData();
    notifyListeners();
  }

  void registrationDeleteByIndex(int id) {
    if (_registerdWarantyModel.batteries != null) {
      _registerdWarantyModel.batteries!
          .removeWhere((battery) => battery.id == id);
      notifyListeners();
    }
  }

// filter function start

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
    _isFilterPress =
        false; // Automatically close search bar when switching tabs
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

  int _id = 0;

  int get id => _id;

  Future<void> setId(int ID) async {
    _id = ID;
    debugPrint("\nid in setId: $ID\n");
    await fetchregisterrequestData();
    notifyListeners();
  }

  // Get Filtered Battery Data
  List<Batteries> get filteredBatteries {
    if (_registerdWarantyModel.batteries == null ||
        _registerdWarantyModel.batteries!.isEmpty) {
      return [];
    }

    return _registerdWarantyModel.batteries!.where((battery) {
      final matchesBatteryName = _batteryNameFilter.isEmpty ||
          (battery.name?.toLowerCase().contains(_batteryNameFilter) ?? false);

      final matchesSerial = _serialFilter.isEmpty ||
          (battery.serialNumber?.toLowerCase().contains(_serialFilter) ??
              false);

      return matchesBatteryName && matchesSerial;
    }).toList();
  }

  // Get Paginated Battery Data
  List<Batteries> get paginatedBatteries {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;

    final filteredList = filteredBatteries;
    return filteredList.sublist(startIndex,
        endIndex > filteredList.length ? filteredList.length : endIndex);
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

  Future<void> requestAccept(int id) async {
    try {
      // Define the API endpoint
      final url = Uri.parse(
          'http://192.168.40.47:3000/battery/registration/accept/$id');

      // Define headers with Authorization token
      final headers = {
        'Authorization': ' ${loginProvider.userData?.token}',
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

  Future<void> requestRejected(int id) async {
    try {
      // Define the API endpoint
      final url = Uri.parse(
          'http://192.168.40.47:3000/battery/registration/reject/$id');

      // Define headers with Authorization token
      final headers = {
        'Authorization': ' ${loginProvider.userData?.token}',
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
        AppUrls.registerRequest,
        token: loginProvider.userData?.token,
      );

      debugPrint("\n registered Data fetch: ${response.responseData}\n");
      debugPrint("Status Code Code: ${response.statusCode}");

      if (response.isSuccess) {
        _registerdWarantyModel =
            RegisterdWarantyModel.fromJson(response.responseData);
        debugPrint(
            "\n registered Data fetch after success: ${_registerdWarantyModel.batteries?[0].name}\n");

        notifyListeners();
      } else {
        debugPrint(
            "\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      debugPrint('Error Fetching Battery Data: $e');
    }
  }

  Future<void> refreshData() async {
    await fetchregisterrequestData();
  }

  String _selectDate = "";
  String get selectDate => _selectDate;
  final TextEditingController datecontroller = TextEditingController();
  Future<void> selectDatePick(BuildContext context) async {
    DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2100));

    if (picked != null) {
      _selectDate = picked.toString().split(" ")[0];
      datecontroller.text = _selectDate;
      notifyListeners();
    }
  }
}
