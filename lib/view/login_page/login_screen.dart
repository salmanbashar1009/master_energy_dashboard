import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../view_models/login_provider.dart';
import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration({String? hintText, Widget? suffixIcon}) {
    return InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8.0),
      ),
      fillColor: Colors.white,
      filled: true,
      hintText: hintText,
      hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xff667085),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: deviceWidth < 600
          ? Center(
              child: Container(
                width: 320, // Adjust width as needed
                margin: EdgeInsets.all(15.r), // Adjust width as needed
                padding: EdgeInsets.all(24.r), // Adjust width as needed
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: _buildLoginForm(),
              ),
            )
          :
          // Large screen layout: Full row with image and form
          Center(
              child: Row(
                children: [
                  // Left-side image
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: const Color(0xFFF6F8FA),
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              width: 180,
                              height: 230,
                              child: Image.asset("assets/images/logo.png"),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: SizedBox(
                              width: 529,
                              height: 236,
                              child: Image.asset("assets/images/bat.png",
                                  fit: BoxFit.cover),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Right-side login form
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.white,
                      padding: EdgeInsets.all(86.r),
                      child: _buildLoginForm(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildLoginForm() {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Login title
          Text(
            "Se connecter",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1D1F2C),
                ),
          ),
          SizedBox(height: 50.h),
          // Email input
          Text(
            "Email*",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1D1F2C),
                ),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: _emailController,
            decoration: inputDecoration(hintText: "Entrer l'email"),
            onChanged: (_) {
              context.read<LoginProvider>().onTextChanged(
                    _emailController.text,
                    _passwordController.text,
                  );
            },
          ),
          SizedBox(height: 12.h),
          // Password input
          Text(
            "Mot de passe*",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1D1F2C),
                ),
          ),
          const SizedBox(height: 6),
          Consumer<LoginProvider>(
            builder: (context, loginProvider, child) {
              return TextFormField(
                obscureText: loginProvider.isObscuredPass,
                controller: _passwordController,
                onChanged: (_) {
                  context.read<LoginProvider>().onTextChanged(
                        _emailController.text,
                        _passwordController.text,
                      );
                },
                decoration: inputDecoration(
                  hintText: "**********",
                  suffixIcon: GestureDetector(
                    onTap: () {
                      context.read<LoginProvider>().toggleObscureTextPass();
                    },
                    child: Icon(
                      loginProvider.isObscuredPass
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          Consumer<LoginProvider>(
            builder: (context, loginProvider, child) {
              return loginProvider.isButtonLoading
                  ? const Center(child: CircularProgressIndicator())
                  : GestureDetector(
                      onTap: !loginProvider.isButtonActive
                          ? null
                          : () async {
                              await loginProvider.onSubmit();
                              if (loginProvider.isSuccessfullyLogin) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          AdminOverviewScreen()),
                                );
                              } else {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text(
                                    "Login Failed!",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Colors.white),
                                  ),
                                  backgroundColor: Colors.red,
                                  behavior: SnackBarBehavior.floating,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  duration: const Duration(milliseconds: 1500),
                                ));
                              }
                            },
                      child: Container(
                        height: 60.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: loginProvider.isButtonActive
                              ? const Color(0XFFE11E1B)
                              : const Color(0xffECEFF3),
                        ),
                        child: Center(
                          child: Text(
                            "Se connecter",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: loginProvider.isButtonActive
                                      ? Colors.white
                                      : const Color(0xff1D1F2C),
                                ),
                          ),
                        ),
                      ),
                    );
            },
          ),
        ],
      ),
    );
  }
}
