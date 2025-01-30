// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class SharedPreferencesService {
//   // Save a string
//   static Future<void> saveToken({required String key, required String value}) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(key, value);
//   }
//
//   // Get a string
//   static Future<String?> getToken({required String key}) async {
//     final prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString(key);
//     return token;
//   }
//
//   static Future<void> deleteToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.remove("userToken");
//   }
// }
//
// class HiveServices {
//   static Future<void> saveToHive(
//       {required String boxName, required dynamic data}) async {
//     try {
//       //       var box = await Hive.openBox('userBox'); // Open Hive box
//       // await box.put('user_key', userModel.toJson()); // Store as Map
//       var box = Hive.box("user");
//
//       String jsonData = jsonEncode(data.toJson());
//
//       await box.put("userData", jsonData);
//     } catch (error) {
//       debugPrint("Error while hive save : $error");
//     }
//   }
//
