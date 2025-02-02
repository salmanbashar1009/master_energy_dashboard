import 'package:battary_warranty_dashboard/view_models/login_provider.dart';
import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/single_user_data_model.dart';

class UsertDetailProvider extends ChangeNotifier {


  UsertDetailProvider(this.loginProvider

      );

  final LoginProvider loginProvider;

  int _id = 0;

  int get id => _id;

  Future<void> setId(int ID) async {
    _id = ID;
    notifyListeners();
    debugPrint("\n Single user  id in setId: $ID\n");
    await fetchSingleUserData();

  }

  SingleUserDataModel _singleUserData = SingleUserDataModel();

  SingleUserDataModel get singleUserData => _singleUserData;

  Future<void> fetchSingleUserData() async {
    try {
      // Make API call using NetworkCaller
      final response = await NetworkCaller().getRequest(
        AppUrls.singleUserData(id),
        token: loginProvider.userData?.token,
      );

      debugPrint("\nResponse Data: ${response.responseData} - ID: ${id}\n");
      debugPrint("Status Code single wahab: ${response.statusCode}");

      // Handle response success
      if (response.isSuccess) {
        // Parse response data into SingleUserDataModel
        _singleUserData = SingleUserDataModel.fromJson(response.responseData);

        // Debug User and Batteries Data
        final user = _singleUserData.data?.user;
        final batteries = _singleUserData.data?.batteries;

        if (user != null) {
          debugPrint("User Details:");
          debugPrint("Name: ${user.name}");
          debugPrint("Email: ${user.email}");
          debugPrint("Role: ${user.role}");
          debugPrint("Address: ${user.address}");
        }

        if (batteries != null && batteries.isNotEmpty) {
          debugPrint("\nBattery Details:");
          for (var battery in batteries) {
            debugPrint("Battery Name: ${battery.name}");
            debugPrint("Battery Serial Number: ${battery.serialNumber}");
            debugPrint("Battery Status: ${battery.status}");
            debugPrint("Purchase Date: ${battery.purchaseDate}");
            debugPrint(
              "Warranty Left: ${battery.warrantyLeft?.month ?? 0} months, "
                  "${battery.warrantyLeft?.day ?? 0} days, "
                  "${battery.warrantyLeft?.percentage ?? 0}%",
            );
          }
        } else {
          debugPrint("No Batteries Found.");
        }

        notifyListeners(); // Notify listeners of data update
      } else {
        debugPrint("Status failed: ${response.responseData}");
      }
    } catch (e) {
      // Log and handle any errors
      debugPrint('Error Fetching Data: $e');
    }
  }



}
