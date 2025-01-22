  import 'package:flutter/cupertino.dart';

class NotificationProvider extends ChangeNotifier {



  bool _isNotificationIconTapped = false;

bool get isNotificationIconTapped => _isNotificationIconTapped;

void onTapNotification (){
  _isNotificationIconTapped = !_isNotificationIconTapped;
}

}