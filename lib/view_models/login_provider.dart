import 'dart:developer';
import 'package:battary_warranty_dashboard/Utils/local_storage_services/local_storage_services.dart';
import 'package:battary_warranty_dashboard/Utils/utils.dart';
import 'package:battary_warranty_dashboard/model/user_model.dart';
import 'package:flutter/material.dart';
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../view/widgets/side_bar_menu.dart';

class LoginProvider extends ChangeNotifier {
  final GlobalKey<FormState> logInGlobalKey = GlobalKey<FormState>();

  UserModel? _userData;
  UserModel? get userData => _userData;

  void setUserData(UserModel user) {
    _userData = user;
    notifyListeners();
  }

  bool _isObscuredPass = true;

  bool get isObscuredPass => _isObscuredPass;

  String _email = "";
  String _password = "";

  void onTextChanged(String email, String password) {
    _email = email;
    _password = password;
    _checkActiveOrInActive();
  }

  bool _isButtonActive = false;
  bool get isButtonActive => _isButtonActive;
  void _checkActiveOrInActive() {
    bool tempIsActive = _email.isNotEmpty &&
        _password.isNotEmpty &&
        _email.contains('@') &&
        _password.length >= 6;
    if (tempIsActive != _isButtonActive) {
      _isButtonActive = !_isButtonActive;
      notifyListeners();
    }
  }

  // Toggle password visibility
  void toggleObscureTextPass() {
    _isObscuredPass = !_isObscuredPass;
    notifyListeners();
  }

  Future<void> onSubmit() async {
    await logIn();
    _email = "";
    _password = "";
    notifyListeners();
    _checkActiveOrInActive();
  }

  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  bool _isSuccessfullyLogin = false;
  bool get isSuccessfullyLogin => _isSuccessfullyLogin;
  // Login method
  Future<void> logIn() async {
    _isButtonLoading = true;
    _isSuccessfullyLogin = false;
    notifyListeners();
    // Validate the form

    // Prepare request body
    final Map<String, String> requestBody = {
      'email': _email,
      'password': _password,
    };

    try {
      // Send the login request
      final response =
          await NetworkCaller().postRequest(AppUrls.login, body: requestBody);

      // Log response details
      debugPrint("\nResponse Data: ${response.responseData}\n");
      debugPrint("Status Code: ${response.statusCode}");

      // Handle response success
      if (response.isSuccess &&
          response.responseData["user"]["role"] == "ADMIN") {
        // Extract the token
        String? token = response.responseData?['token'];
        debugPrint("\nToken : $token\n");
        debugPrint(
            "\nRole of account : ${response.responseData["user"]["role"]}\n");
        _userData = UserModel.fromJson(response.responseData);
        await HiveServices.saveToHive(boxName: "user", data: _userData);
        _isSuccessfullyLogin = true;
      } else {
        debugPrint("\nLogin Failed\n");
        _isSuccessfullyLogin = false;

        // Utils.showToast(
        //   message:
        //       'Invalid credentials. Please try again.',
        //   backgroundColor: Colors.red,
        // );
        // Handle invalid credentials or API error
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //       content: Text(response.responseData['message'] ??
        //           'Invalid credentials. Please try again.')),
        // );
      }
    } catch (e) {
      _isSuccessfullyLogin = false;

      // Catch network or unexpected errors
      debugPrint('Login Error: $e');
      // Utils.showToast(
      //   message: "Network error. Please try again later.",
      //   backgroundColor: Colors.red,
      // );
      notifyListeners();
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(content: Text('Network error. Please try again later.')),
      // );
    }
    _isButtonLoading = false;
    notifyListeners();
  }
}
