import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/customTextfield.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/login_button.dart';
import 'package:battary_warranty_dashboard/view_models/obscure_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/login_provider.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProvider>();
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
                padding: const EdgeInsets.all(86),
                child: Center(
                  child: Form(
                    key: loginProvider.logInGlobalKey,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.3,
                      height: 600,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Login title
                          Text(
                            "Log in",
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
                            "Email",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF1D1F2C),
                                ),
                          ),
                          const SizedBox(height: 6),
                          MyTextfield(
                            controller: loginProvider.emailController,
                            hinText: "Enter Email",
                            obsecureText: false,
                          ),

                          const SizedBox(height: 12),
                          // Password input
                          Text(
                            "Password",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF1D1F2C),
                                ),
                          ),
                          const SizedBox(height: 6),
                          Consumer<ObscureProvider>(
                            builder: (context, obscureProvider, child) {
                              return MyTextfield(
                                controller: loginProvider.passwordController,
                                hinText: "***********",
                                obsecureText: obscureProvider.obsText,
                                suffixIcon: GestureDetector(
                                  onTap: obscureProvider.toggle,
                                  child: Icon(
                                    obscureProvider.obsText
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                          // Forgot Password
                          Align(
                            alignment: Alignment.bottomRight,
                            child: GestureDetector(
                              onTap: () {
                                // Add forgot password logic here
                              },
                              child: Text(
                                "Forgot Password?",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xffE11E1B),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xffE11E1B),
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          // Login Button
                          LoginButton(
                            onTap: () {
                              // Add login logic here
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AdminOverviewScreen(),
                                ),
                              );
                            },
                            text: "Log in",
                            color: const Color(0xFFE11E1B),
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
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
