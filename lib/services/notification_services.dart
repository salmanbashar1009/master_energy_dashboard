// import 'dart:io'; // Import for platform detection
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// class FirebaseMessagingService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   // final FlutterLocalNotificationsPlugin _localNotificationsPlugin = FlutterLocalNotificationsPlugin();
//
//   Future<void> initialize() async {
//     try {
//       //  Only enable auto-init on Android and iOS
//       if (Platform.isAndroid || Platform.isIOS) {
//         await FirebaseMessaging.instance.setAutoInitEnabled(true);
//         debugPrint("FCM auto-init enabled.");
//       } else {
//         debugPrint("FCM auto-init is not required on this platform.");
//       }
//     } catch (e) {
//       debugPrint("Error enabling FCM auto-init: $e");
//     }
//
//     // Request permission for notifications
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       debugPrint("User granted permission for notifications.");
//     } else {
//       debugPrint("User denied or hasn't accepted notification permissions.");
//     }
//
//     // Retrieve FCM token
//     String? token = await getToken();
//     if (token != null) {
//       debugPrint("FCM Token: $token");
//       // TODO: Send token to backend
//     }
//
//     // Listen for token refresh
//     FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
//       debugPrint("FCM Token refreshed: $newToken");
//       // TODO: Send updated token to backend
//     }).onError((err) {
//       debugPrint("Error getting refreshed token: $err");
//     });
//
//     // Listen for foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       debugPrint("Received foreground message: ${message.notification?.title}, ${message.notification?.body}");
//     });
//   }
//
//   Future<String?> getToken() async {
//     return await FirebaseMessaging.instance.getToken(
//       vapidKey: "BKagOny0KF_2pCJQ3m....moL0ewzQ8rZu", // Required for web push
//     );
//   }
// }