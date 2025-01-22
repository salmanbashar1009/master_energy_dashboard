import 'package:flutter/material.dart';

class ObscureProvider with ChangeNotifier {
  bool _obsText = true;
  bool get obsText => _obsText;
  void toggle() {
    _obsText = !_obsText;
    notifyListeners();
  }
}
