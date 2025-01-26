import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/customTextfield.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/login_button.dart';
import 'package:battary_warranty_dashboard/view/widgets/side_bar_menu.dart';
import 'package:battary_warranty_dashboard/view_models/obscure_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/login_provider.dart';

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
        borderSide: BorderSide(
          color: Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(8.0), // Circular border
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(8.0), // Circular border
      ),
      fillColor: const Color(0xffFFFFFF),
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
    // final loginProvider = context.watch<LoginProvider>();
    return Scaffold(
      body: Center(
        child: Row(
          children: [
            // Left side image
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
                        child: Image.asset(
                          "assets/images/logo.png",
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: SizedBox(
                        width: 529,
                        height: 236,
                        child: Image.asset(
                          "assets/images/bat.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Right side login form
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.all(86.r),
                child: SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Login title
                      Text(
                        "Se connecter",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1D1F2C),
                            ),
                      ),
                      const SizedBox(height: 50),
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
                        autofocus: false,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                        controller: _emailController,
                        decoration: inputDecoration(hintText: "Entrer l'email"),
                        onChanged: (_) {
                          context.read<LoginProvider>().onTextChanged(
                                _emailController.text,
                                _passwordController.text,
                              );
                        },
                      ),

                      const SizedBox(height: 12),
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
                          autofocus: false,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                          decoration: inputDecoration(
                            hintText: "**********",
                            suffixIcon: GestureDetector(
                              onTap: () {
                                context
                                    .read<LoginProvider>()
                                    .toggleObscureTextPass();
                              },
                              child: Consumer<LoginProvider>(
                                  builder: (context, loginProvider, child) {
                                return !loginProvider.isObscuredPass
                                    ? Icon(Icons.visibility)
                                    : Icon(Icons.visibility_off);
                              }),
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 32),

                      Consumer<LoginProvider>(
                          builder: (context, loginScreenProvider, child) {
                        return loginScreenProvider.isButtonLoading
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: Colors.blue,
                                ),
                              )
                            : GestureDetector(
                                onTap: !loginScreenProvider.isButtonActive
                                    ? () {
                                        debugPrint(
                                            "\n\nButton is inactive\n\n");
                                      }
                                    : () async {
                                        debugPrint("\n\nButton is active\n\n");

                                        await loginScreenProvider.onSubmit();
                                        if (loginScreenProvider
                                            .isSuccessfullyLogin) {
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
                                                  ?.copyWith(
                                                    color: Colors.white,
                                                  ),
                                            ),
                                            backgroundColor: Colors.red,
                                            behavior: SnackBarBehavior.floating,
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 20),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            duration:
                                                Duration(milliseconds: 1500),
                                          ));
                                        }
                                      },
                                child: Container(
                                  height: 60.h,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 8.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                    color: !loginScreenProvider.isButtonActive
                                        ? Color(0xffECEFF3)
                                        : Color(0XFFE11E1B),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Se connecter",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: !loginScreenProvider
                                                    .isButtonActive
                                                ? Color(0xff1D1F2C)
                                                : Colors.white,
                                          ),
                                    ),
                                  ),
                                ),
                              );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
