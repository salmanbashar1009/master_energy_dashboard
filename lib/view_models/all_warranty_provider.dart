import 'package:flutter/cupertino.dart';

class AllWarrantyProvider extends ChangeNotifier {
  AllWarrantyProvider() {
    countActiveBatteries();
  }

  final List<Map<String, dynamic>> _battaryData = [
    {
      "Product Name": "Battery-1",
      "Serial Number": "EE-EE-LL-JJ",
      "Warranty Left": "09",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-2",
      "Serial Number": "AA-BB-CC-DD",
      "Warranty Left": "08",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-3",
      "Serial Number": "FF-GG-HH-II",
      "Warranty Left": "07",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-4",
      "Serial Number": "JJ-KK-LL-MM",
      "Warranty Left": "06",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-5",
      "Serial Number": "NN-OO-PP-QQ",
      "Warranty Left": "05",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-6",
      "Serial Number": "RR-SS-TT-UU",
      "Warranty Left": "04",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-7",
      "Serial Number": "VV-WW-XX-YY",
      "Warranty Left": "03",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-8",
      "Serial Number": "ZZ-AA-BB-CC",
      "Warranty Left": "02",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-9",
      "Serial Number": "DD-EE-FF-GG",
      "Warranty Left": "01",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-10",
      "Serial Number": "HH-II-JJ-KK",
      "Warranty Left": "12",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-11",
      "Serial Number": "LL-MM-NN-OO",
      "Warranty Left": "11",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-12",
      "Serial Number": "PP-QQ-RR-SS",
      "Warranty Left": "10",
      "Status": "Expired",
      "Action": "Contact Support",
    },
    {
      "Product Name": "Battery-13",
      "Serial Number": "TT-UU-VV-WW",
      "Warranty Left": "09",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-14",
      "Serial Number": "XX-YY-ZZ-AA",
      "Warranty Left": "08",
      "Status": "Active",
      "Action": "Renew",
    },
    {
      "Product Name": "Battery-15",
      "Serial Number": "BB-CC-DD-EE",
      "Warranty Left": "07",
      "Status": "Expired",
      "Action": "Contact Support",
    },
  ];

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
  List<Map<String, dynamic>> get batteryData {
    if (_productName.isEmpty) {
      return _battaryData;
    } else {
      return _battaryData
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
