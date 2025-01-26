import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String email = '';
  String phone = '';
  String password = '';

  bool get isFormValid =>
      email.isNotEmpty && phone.isNotEmpty && password.isNotEmpty;

  void updateEmail(String value) {
    email = value;
    notifyListeners();
  }

  void updatePhone(String value) {
    phone = value;
    notifyListeners();
  }

  void updatePassword(String value) {
    password = value;
    notifyListeners();
  }
}
