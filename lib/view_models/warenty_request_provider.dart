import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/waranty_request.dart';
import 'login_provider.dart';

class WarentyRequestProvider extends ChangeNotifier {
  final LoginProvider loginProvider;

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

  // **Warranty Request Model**
  WarentyRequestModel _warentyRequestModel = WarentyRequestModel();
  WarentyRequestModel get warentyRequestModel => _warentyRequestModel;

  Warranties? _selectedWarranty;
  Warranties? get selectedWarranty => _selectedWarranty;

  List<Warranties> get warrantyList => _warentyRequestModel.warranties ?? [];


  /// **Find Warranty by ID**
  void warrantRequestDetail(int id) {
    debugPrint("\n\n\n\n user ID :  ${id}");
    debugPrint("\n\n\n\n user ID data type :  ${id} (Type: ${id.runtimeType})");


    _selectedWarranty = warrantyList.firstWhere(

          (warranty) => warranty.id == id,

      orElse: () => Warranties(), // Returns an empty object if not found
    );
    notifyListeners();
  }

  void warrantyRequestDeleteByIndex(int id) {
    if (_warentyRequestModel.warranties != null) {
      _warentyRequestModel.warranties!
          .removeWhere((battery) => battery.id == id);
      notifyListeners();
    }
  }

  /// **Delete Warranty by ID**
  // void warrantyRequestDeleteByIndex(int id) {
  //   if (_warentyRequestModel.warranties != null) {
  //     _warentyRequestModel.warranties!.removeWhere((warranty) => warranty.id == id);
  //     notifyListeners();
  //   }
  // }

  /// **Filtering Variables**
  String _serialFilter = '';
  String _batteryNameFilter = '';
  bool _isFilterPress = false;

  String get serialFilter => _serialFilter;
  String get batteryNameFilter => _batteryNameFilter;
  bool get isFilterPress => _isFilterPress;

  /// **Pagination Variables**
  int _currentPage = 1;
  final int _itemsPerPage = 10;

  int get currentPage => _currentPage;

  // Controllers for TextFields
  TextEditingController batteryNameController = TextEditingController();
  TextEditingController serialNumberController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  /// **Toggle Filter UI**
  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }

  void resetSearchBar() {
    _isFilterPress = false;
    notifyListeners();
  }

  /// **Set Serial Number Filter**
  void setSerialFilter(String value) {
    _serialFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }

  /// **Set Battery Name Filter**
  void setBatteryNameFilter(String value) {
    _batteryNameFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }

  /// **Update Battery Name Filter**
  void updateBatteryFilter(String value) {
    _batteryNameFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }

  /// **Update Serial Number Filter**
  void updateSerialFilter(String value) {
    _serialFilter = value.toLowerCase();
    _currentPage = 1;
    notifyListeners();
  }

  /// **Clear all filters**
  void clearFilters() {
    _serialFilter = '';
    _batteryNameFilter = '';
    batteryNameController.clear();
    serialNumberController.clear();
    _currentPage = 1;
    notifyListeners();
  }

  /// **Get Filtered Warranty Data**
  List<Warranties> get filteredWarranties {
    if (_warentyRequestModel.warranties == null ||
        _warentyRequestModel.warranties!.isEmpty) {
      return [];
    }

    return _warentyRequestModel.warranties!.where((warranty) {
      final matchesSerial = _serialFilter.isEmpty ||
          (warranty.serialNumber?.toLowerCase().contains(_serialFilter) ??
              false);

      final matchesBatteryName = _batteryNameFilter.isEmpty ||
          (warranty.battery?.name?.toLowerCase().contains(_batteryNameFilter) ??
              false);

      return matchesSerial && matchesBatteryName;
    }).toList();
  }

  /// **Paginated Warranties**
  List<Warranties> get paginatedWarranties {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;

    final filteredList = filteredWarranties;
    return filteredList.sublist(startIndex,
        endIndex > filteredList.length ? filteredList.length : endIndex);
  }

  /// **Pagination Methods**
  int get totalPages => (filteredWarranties.length / _itemsPerPage).ceil();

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

  /// **Approve Warranty Request**
  Future<void> warrantyRequstAccept(int id) async {
    try {
      final url = Uri.parse('${AppUrls.baseUrl}/warranty/approve/$id');
      final headers = {'Authorization': '${loginProvider.userData?.token}'};

      final response = await http.patch(url, headers: headers);

      if (response.statusCode == 200) {
        debugPrint(" Warranty Request Approved Successfully");
        warrantyRequestDeleteByIndex(id);
      } else {
        debugPrint(
            " Approval Failed: ${response.statusCode} - ${response.body}");
      }
    } catch (err) {
      debugPrint("Error in warrantyRequstAccept(): $err");
    }
  }

  /// **Reject Warranty Request**
  Future<void> warrantyRequstReject(int id) async {
    try {
      final url = Uri.parse('${AppUrls.baseUrl}/warranty/reject/$id');
      final headers = {'Authorization': '${loginProvider.userData?.token}'};

      final response = await http.patch(url, headers: headers);

      if (response.statusCode == 200) {
        debugPrint("Warranty Request Rejected Successfully");
        warrantyRequestDeleteByIndex(id);
      } else {
        debugPrint(
            "Rejection Failed: ${response.statusCode} - ${response.body}");
      }
    } catch (err) {
      debugPrint("Error in warrantyRequstReject(): $err");
    }
  }

  List<Warranties>? _warranty;
  List<Warranties>? get warranty => _warranty;
  Future<void> fetchregisterrequestData() async {
    debugPrint("\nUser token: ${loginProvider.userData?.token}\n");

    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.warrantyRequest,
        token: loginProvider.userData?.token,
      );

      debugPrint(
          "\n Warranty request Data Fetch Response d: ${response.responseData}\n");
      debugPrint(
          "\n Warranty request Data Fetch Response d: ${response.responseData}\n");
      debugPrint("Status Code: ${response.statusCode}");

      if (response.isSuccess) {
        _warentyRequestModel =
            WarentyRequestModel.fromJson(response.responseData);
        _warranty = _warentyRequestModel.warranties;

        debugPrint(
            "\n Warranty request Data Fetch Response d serial: ${_warranty?[0].battery?.name}\n");
        notifyListeners();
      } else {
        debugPrint(
            "\n Failed to Fetch Warranty Data: ${response.responseData['message'] ?? 'Unknown error'}\n");
      }
    } catch (e) {
      debugPrint('Error Fetching Warranty Data: $e');
    }
  }
}
