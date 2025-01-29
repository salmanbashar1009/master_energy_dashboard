

import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../model/registerd_request_model.dart';
import 'login_provider.dart';

class RegistrationRequestProvider extends ChangeNotifier{

  LoginProvider loginProvider;

  RegisterdWarantyModel _registerdWarantyModel = RegisterdWarantyModel();

  RegisterdWarantyModel get registerdWarantyModel => _registerdWarantyModel; // Getter to access data in the UI

  RegistrationRequestProvider(this.loginProvider) {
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

  Batteries? _batteries;
  Batteries? get battery => _batteries;

  void registrationWarrantyDetail(int id) {
    _batteries = registerdWarantyModel?.batteries?.firstWhere(
          (warrantyId) => warrantyId.id == id,

    );
    debugPrint("\n${battery.toString()}\n");

    debugPrint("Single registrationwarrantDetail data : ${battery?.serialNumber}   name ${battery?.name}");
    fetchregisterrequestData();
    notifyListeners();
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
        _registerdWarantyModel = RegisterdWarantyModel.fromJson(response.responseData);
        debugPrint("\n registered Data fetch after success: ${_registerdWarantyModel.batteries?[0].name}\n");

        notifyListeners();
      } else {
        debugPrint("\nFailed to fetch battery data: ${response.responseData['message'] ?? 'Unknown error'}.\n");
      }
    } catch (e) {
      debugPrint('Error Fetching Battery Data: $e');
    }
  }
}

