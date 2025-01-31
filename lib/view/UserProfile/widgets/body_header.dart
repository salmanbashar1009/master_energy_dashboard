import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BodyHeader extends StatelessWidget {
  const BodyHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(1.5),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1.5),
        4: FlexColumnWidth(1),
        5: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: Color(0xFFF6F8FA),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  left: 16, top: 16, bottom: 16, right: 8),
              child: Text('Product Name',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1D1F2C))),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: Text('Serial Number',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1D1F2C))),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: Text('Issue Date',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1D1F2C))),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
              child: Text('Warranty Left',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1D1F2C))),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              child: Text('Status',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF1D1F2C))),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 8.0, top: 16, bottom: 16, right: 16),
              child: Row(
                children: [
                  Spacer(),
                  Text('Action',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1D1F2C))),
                  Spacer(),
                  Spacer(),
                ],
              ),
            )
          ],
        ),
      ],
    );
  }
}
