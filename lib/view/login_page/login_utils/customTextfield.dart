import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hinText;
  final bool obsecureText;
  final Widget? suffixIcon;
  final Function(String)? onChanged; // Add onChanged callback

  const MyTextfield({
    super.key,
    required this.controller,
    required this.hinText,
    required this.obsecureText,
    this.suffixIcon,
    this.onChanged, // Accept onChanged as a parameter
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: false,
      style: Theme.of(context)
          .textTheme
          .bodyMedium
          ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
      controller: controller,
      obscureText: obsecureText,
      onChanged: onChanged,
      // Use the onChanged callback here
      decoration: InputDecoration(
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
        hintText: hinText,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xff667085),
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
