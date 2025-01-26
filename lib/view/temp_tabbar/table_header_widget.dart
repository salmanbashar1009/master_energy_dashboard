import 'package:flutter/material.dart';

// Header cell widget
class HeaderCell extends StatelessWidget {
  final String text;

  const HeaderCell({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white, // Text color for the header
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.left, // Align header text to the left
      ),
    );
  }
}
