import 'package:battary_warranty_dashboard/Utils/api_services/network_caller.dart';
import 'package:battary_warranty_dashboard/model/admin_notification_model.dart';
import 'package:battary_warranty_dashboard/view_models/login_provider.dart';
import 'package:flutter/cupertino.dart';

import '../Utils/api_services/api_end_point.dart';

class NotificationProvider extends ChangeNotifier {
  LoginProvider loginProvider;

  NotificationProvider(this.loginProvider) {
    fetchAdminNotification();
  }

  bool _isNotificationIconTapped = false;

  bool get isNotificationIconTapped => _isNotificationIconTapped;

  void onTapNotification() {
    _isNotificationIconTapped = !_isNotificationIconTapped;
  }

  AdminNotificationModel _adminNotificationModel = AdminNotificationModel();

  AdminNotificationModel get adminNotificationModel => _adminNotificationModel;

  List<Notifications>? _notification;

  List<Notifications>? get notification => _notification;

  Future<void> fetchAdminNotification() async {
    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.adminNotification,
        token: loginProvider.userData?.token,
      );

      if (response.isSuccess) {
        _adminNotificationModel = AdminNotificationModel.fromJson(response.responseData);
        _notification = _adminNotificationModel.notifications ?? [];
        debugPrint("\n\n Notification data  ${_adminNotificationModel.notifications?[0].title}");
        notifyListeners();
      }
    } catch (e) {
      debugPrint("\n\n Error fetching notifications: $e");
    }
  }
}
