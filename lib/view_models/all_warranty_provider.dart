import 'package:battary_warranty_dashboard/view_models/login_provider.dart';
import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/battery_model.dart';

class AllWarrantyProvider extends ChangeNotifier {

  bool _isFilterPress = false;

  bool get isFilterPress => _isFilterPress;

  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }

  ///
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

  ///
  LoginProvider loginProvider;

  BattaryModel _batteryModel = BattaryModel();

  BattaryModel get batteryModel => _batteryModel; // Getter to access data in the UI

  // Constructor to automatically fetch battery data on initialization
  AllWarrantyProvider(this.loginProvider) {
    fetchBatteryData();
  }

  // Fetch Battery Data
  Future<void> fetchBatteryData() async {
    debugPrint("\nUser token : ${loginProvider.userData?.token}\n");

    try {
      // Make API call using NetworkCaller
      final response = await NetworkCaller().getRequest(
        AppUrls.allwarrenty,
        token: loginProvider.userData?.token,
      );

      debugPrint("\nResponse Data: ${response.responseData}\n");
      debugPrint("Status Code: ${response.statusCode}");

      // Handle response success
      if (response.isSuccess) {
        // Parse response data into BatteryModel
        _batteryModel = BattaryModel.fromJson(response.responseData);
        debugPrint("\nBattery Model Data: ${_batteryModel.toString()}\n");

        notifyListeners(); // Notify listeners of data update
      } else {
        debugPrint("\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      // Log and handle any errors
      debugPrint('Error Fetching Battery Data: $e');
    }
  }
}
