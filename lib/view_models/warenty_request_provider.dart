

import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/registerd_request_model.dart';
import '../model/waranty_request.dart';
import 'login_provider.dart';

class WarentyRequestProvider extends ChangeNotifier{

  LoginProvider loginProvider;

  WarentyRequestModel _warentyRequestModel = WarentyRequestModel();

  WarentyRequestModel get warentyRequestModel => _warentyRequestModel; // Getter to access data in the UI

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


  bool _isFilterPress = false;

  bool get isFilterPress => _isFilterPress;

  void toggleFilter() {
    _isFilterPress = !_isFilterPress;
    notifyListeners();
  }


  //

  Warranties? _warranty;
  Warranties? get warranty => _warranty;

  void warrantRequestDetail(int id) {
    _warranty = warentyRequestModel.warranties?.firstWhere(
          (warrantyId) => warrantyId.id == id,

    );
    debugPrint("\n${warranty.toString()}\n");

    debugPrint("Single warranty request data : ${warranty?.serialNumber}   name ${warranty?.requestDate}");
    fetchregisterrequestData();
    notifyListeners();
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

