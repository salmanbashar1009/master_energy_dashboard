import 'dart:convert';

import 'package:battary_warranty_dashboard/Utils/api_services/api_end_point.dart';
import 'package:battary_warranty_dashboard/model/user_model.dart';
import 'package:flutter/material.dart';

import '../Utils/api_services/network_caller.dart';
import '../Utils/local_storage_services/local_storage_services.dart';
import '../utils/utils.dart';
import 'login_provider.dart';


class SplashScreenProvider with ChangeNotifier {
  LoginProvider loginScreenProvider;

  SplashScreenProvider(this.loginScreenProvider);

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  bool _isLogIn = false;

  bool get isLogIn => _isLogIn;

  Future<void> checkIsUserLogin() async {
    _isLoading = true;
    _isLogIn = false;
    notifyListeners();
    try {
      var userData = await HiveServices.getFromHive(boxName: "user");
debugPrint("\nSaved data $userData\n");
      if (userData != null) {
        final response = await NetworkCaller().getRequest(
          '${AppUrls.baseUrl}/users/verify',
          token: userData['token'],
        );

        if (response.isSuccess == true) {

          debugPrint("\nAuto login successful\n");
          loginScreenProvider.setUserData(UserModel.fromJson(response.responseData));


          await HiveServices.saveToHive(
            boxName: 'user',
            data: loginScreenProvider.userData,
          );

          _isLogIn = true;
          _isLoading = false;

          debugPrint("\n\nfrom api, decoded data : $response.responseData\n\n");
        } else {
          await HiveServices.removeFromHive(boxName: 'user');
          debugPrint("\nToken is Expired.\nLogin screen redirecting...\n");

          _isLogIn = false;
          _isLoading = false;

        }
      } else {
        _isLogIn = false;
        _isLoading = false;

      }
    } catch (error) {
      _isLogIn = false;
      _isLoading = false;
      notifyListeners();
      debugPrint(
          "\nError while checking is User login or not. Error : $error\n");
    }

    notifyListeners();
  }
}