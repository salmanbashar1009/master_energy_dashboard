// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// class ApiServices {
//   static const baseUrl =
//       'https://quantum-maritime-canal-finite.trycloudflare.com';
//
//   static Future<dynamic> postToApi(
//       {required String url,
//         required Map<String, dynamic> body,
//         Map<String, String>? headers}) async {
//     try {
//       // http.Response response = await http.post(Uri.parse(url),
//       //     body: body
//       // );
//
//       debugPrint("\n\nIn api services : email and password : $body\n\n");
//       http.Response response =
//       await http.post(Uri.parse(url), body: body, headers: headers);
//       return response;
//     } catch (error) {
//       debugPrint("Error : $error}");
//       return {"success": "Failed"};
//     }
//   }
//
//   static Future<dynamic> fetchFromApi(
//       {required String url, String? header}) async {
//     try {
//       final headers = {
//         'Authorization': header ?? "",
//       };
//       debugPrint("\nURL : $url\n");
//
//       http.Response response = await http.get(
//         Uri.parse(url),
//         headers: headers,
//       );
//
//       return response;
//     } catch (error) {
//       debugPrint("Error : ${error}\n");
//       return {"success": "Failed"};
//     }
//   }
// }