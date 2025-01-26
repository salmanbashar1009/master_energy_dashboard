import 'package:flutter/cupertino.dart';

class AllWarrantyProvider extends ChangeNotifier {
  AllWarrantyProvider() {
    countActiveBatteries();
  }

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
    {
      "Product Name": "Battery-5",
      "Serial Number": "NN-OO-PP-QQ",
      "Issue Date": "12-2-2024",
      "Warranty Left": "05",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-6",
      "Serial Number": "RR-SS-TT-UU",
      "Issue Date": "12-2-2024",
      "Warranty Left": "04",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-7",
      "Serial Number": "VV-WW-XX-YY",
      "Issue Date": "12-2-2024",
      "Warranty Left": "03",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-8",
      "Serial Number": "ZZ-AA-BB-CC",
      "Issue Date": "12-2-2024",
      "Warranty Left": "02",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-9",
      "Serial Number": "DD-EE-FF-GG",
      "Issue Date": "12-2-2024",
      "Warranty Left": "01",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-10",
      "Serial Number": "HH-II-JJ-KK",
      "Issue Date": "12-2-2024",
      "Warranty Left": "12",
      "Status": "Active",
      "Action": "Renew",
    },
  ];
//view all battery

  bool _isbackbuttonShow = false;
  bool get isbackbuttonShow => _isbackbuttonShow;
  bool _pressViewAll = false;
  bool get pressViewAll => _pressViewAll;
  void viewAllPress() {
    _pressViewAll = !_pressViewAll;
    _isbackbuttonShow = !_isbackbuttonShow;
    notifyListeners();
  }

  //view all battery

  int _currentPage = 1;
  int _itemsPerPage = 8;

  // Getters
  //List<Map<String, dynamic>> get battaryData => _battaryData;
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  int get totalPages => (_battaryData.length / _itemsPerPage).ceil();
  int get totalItems => _battaryData.length;

  // Setters
  void setUserData(List<Map<String, dynamic>> data) {
    _battaryData = data;
    notifyListeners();
  }

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void setItemsPerPage(int items) {
    _itemsPerPage = items;
    _currentPage = 1; // Reset to the first page
    notifyListeners();
  }

  List<Map<String, dynamic>> get paginatedData {
    return _battaryData
        .skip((_currentPage - 1) * _itemsPerPage)
        .take(_itemsPerPage)
        .toList();
  }

  List<Map<String, dynamic>> get batteryData {
    if (_productName.isEmpty) {
      return paginatedData;
    } else {
      return paginatedData
          .where((battery) =>
              battery["Product Name"]
                  .toString()
                  .toLowerCase()
                  .contains(_productName.toLowerCase()) &&
              battery["Serial Number"]
                  .toString()
                  .toLowerCase()
                  .contains(_productSerial.toLowerCase()))
          .toList(); // Convert the result to a list
    }
  }

  //total active battary
  int _allActiveBatteries = 0;

  int get allActiveBatteries => _allActiveBatteries;

  void countActiveBatteries() {
    final activeBatteries = _battaryData.where((battery) {
      return battery["Status"] == "Active";
    }).toList();

    _allActiveBatteries = activeBatteries.length;

    notifyListeners();
  }
  //clear input field

  String _productSerial = '';
  TextEditingController productSerialController = TextEditingController();

  String get productSerial => _productSerial;

  void updateProductSerial(String value) {
    _productSerial = value;
    notifyListeners();
  }

  void clearProductSerial() {
    _productSerial = '';
    productSerialController.clear();
    notifyListeners();
  }

  String _productName = '';
  TextEditingController productNameController = TextEditingController();

  String get productName => _productName;

  void updateProductName(String value) {
    _productName = value;
    notifyListeners();
  }

  void clearProductName() {
    _productName = '';
    productNameController.clear();
    notifyListeners();
  }

  // clear input field

  //List<Map<String, dynamic>> get battaryData => _battaryData;

  void addNotification(Map<String, dynamic> notification) {
    _battaryData.add(notification);
    notifyListeners();
  }

  bool _isFilterPress = false;

  bool get isFilterPress => _isFilterPress;

  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }

  bool _isDetailsShow = false;
  bool get isDetailsShow => _isDetailsShow;

  void toggleDetailsShow() {
    _isDetailsShow = !_isDetailsShow;
    notifyListeners();
  }

  void deleteBattery(int index) {
    if (index >= 0 && index < _battaryData.length) {
      _battaryData.removeAt(index);
      notifyListeners();
    }
  }

  Map<String, dynamic> _singleBattery = {};
  Map<String, dynamic> get singleBattery => _singleBattery;

  void setBattery(int index) {
    _singleBattery = _battaryData[index];
    notifyListeners();
  }
}
