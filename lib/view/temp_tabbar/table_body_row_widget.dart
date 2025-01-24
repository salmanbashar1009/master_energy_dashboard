// import 'package:flutter/material.dart';
//
// // Data row widget
// class DataRowWidget extends StatelessWidget {
//   final List<dynamic> cells;
//
//   const DataRowWidget({Key? key, required this.cells}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return TableRow(
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(color: Colors.grey, width: 1), // Bottom border only
//         ),
//       ),
//       children: cells.map((cell) {
//         if (cell is Row) {
//           return Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: cell,
//           );
//         }
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             cell,
//             textAlign: TextAlign.left, // Align data text to the left
//           ),
//         );
//       }).toList(),
//     );
//   }
// }
