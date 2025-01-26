import 'dart:developer';
import 'package:flutter/material.dart';
import '../Utils/api_services/api_end_point.dart';
import '../Utils/api_services/network_caller.dart';
import '../view/widgets/side_bar_menu.dart';

class LoginProvider extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> logInGlobalKey = GlobalKey<FormState>();

  bool _isObscuredPass = true;

  bool get isObscuredPass => _isObscuredPass;

  // Toggle password visibility
  void toggleObscureTextPass() {
    _isObscuredPass = !_isObscuredPass;
    notifyListeners();
  }

  // Login method
  Future<void> logIn(BuildContext context) async {
    // Validate the form
    if (!(logInGlobalKey.currentState?.validate() ?? false)) {
      return;
    }

    // Prepare request body
    final Map<String, String> requestBody = {
      'email': emailController.text.trim(),
      'password': passwordController.text.trim(),
    };

    try {
      // Send the login request
      final response = await NetworkCaller().postRequest(AppUrls.login, body: requestBody);

      // Log response details
      debugPrint("Response Data: ${response.responseData}");
      debugPrint("Status Code: ${response.statusCode}");

      // Handle response success
      if (response.isSuccess) {
        // Extract the token
        String? token = response.responseData['data']?['token'];

        // Navigate if token is valid
        if (token != null && token.isNotEmpty) {
          debugPrint('Login Successful, Token: $token');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) =>  SideBarMenu()),
          );
        } else {
          // Token is missing or empty
          log('Login failed: Token is null or empty');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login failed. Please try again.')),
          );
        }
      } else {
        // Handle invalid credentials or API error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.responseData['message'] ?? 'Invalid credentials. Please try again.')),
        );
      }
    } catch (e) {
      // Catch network or unexpected errors
      debugPrint('Login Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Network error. Please try again later.')),
      );
    }
  }

  // Clean up controllers
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
