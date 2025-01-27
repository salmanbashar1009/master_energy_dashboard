import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFECEFF3),
      child: Padding(
        padding: EdgeInsets.all(40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Profile"),
            SizedBox(
              height: 18.h,
            ),
            Container(
              width: double.infinity,
              height: 482,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20.r)),
              child: Padding(
                padding: EdgeInsets.all(48.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with Logo and Title
                    Row(
                      children: [
                        // Logo Container
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Image.asset(
                                  'assets/images/user1.png',
                                  width: 80,
                                  height: 80, // Add your logo asset
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Positioned(
                                right: 4,
                                bottom: 4,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Title and Subtitle
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Master Energy',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall!
                                    .copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 22,
                                        color: Color((0xFF1D1F2C)))),
                            Text('Admin',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: Color((0xFF9A9A9A))))
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 48),
                    buildTextField(
                      label: "Name",
                      icon: Icons.done_outline_sharp,
                      iconColor: Color(0xFF067647),
                      iconBoxColor: Color(0xFFECFAF2),
                    ),
                    const SizedBox(height: 16),

                    buildTextField(
                      label: "Email",
                      icon: Icons.mode_edit_outline_outlined,
                      iconColor: Color(0xFF4A4C56),
                      iconBoxColor: Color(0xFFF6F8FA),
                    ),
                    const SizedBox(height: 16),
                    buildTextField(
                      label: "Password",
                      icon: Icons.mode_edit_outline_outlined,
                      iconColor: Color(0xFF4A4C56),
                      iconBoxColor: Color(0xFFF6F8FA),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class buildTextField extends StatelessWidget {
  buildTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.iconColor,
    this.iconBoxColor,
  });

  // final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color iconColor;
  final iconBoxColor;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorHeight: 32,
      decoration: InputDecoration(
          labelText: label,
          hintText: "",
          labelStyle: TextStyle(
              color: Color(0xFF777E90),
              fontSize: 12,
              fontWeight: FontWeight.w400),
          floatingLabelAlignment: FloatingLabelAlignment.start,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))),
          suffixIcon: Container(
              width: 26,
              height: 26,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: iconBoxColor,
                  borderRadius: BorderRadius.circular(8.r)),
              child: Icon(
                icon,
                color: iconColor,
                size: 16,
              ))),
    );
  }
}
