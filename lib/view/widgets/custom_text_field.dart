import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key, required this.label, required this.icon, required this.iconColor, this.iconBoxColor,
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
          labelStyle: TextStyle(color: Color(0xFF777E90),
              fontSize: 12,
              fontWeight: FontWeight.w400),
          floatingLabelAlignment: FloatingLabelAlignment.start,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))
          ),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))
          ),
          suffixIcon: Container(
              width: 26,
              height: 26,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: iconBoxColor,
                  borderRadius: BorderRadius.circular(8.r)
              ),
              child: Icon(icon, color: iconColor, size: 16,))
      ),
    );
  }
}