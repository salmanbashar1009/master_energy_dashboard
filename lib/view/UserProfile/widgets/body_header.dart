import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsHeader extends StatelessWidget {
  const ProductDetailsHeader(
      {super.key,
      required this.text1,
      required this.widget,
      required this.text2,
      required this.text3,
      required this.text4,
      });

  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xFFF6F8FA),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          )),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Text(text1),
            Spacer(),
            SizedBox(width: 10.w,),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(text2),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(left: 28.0),
              child: Text(text3),
            ),
            SizedBox(
              width: 30.w,
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(text4),
            ),
            Spacer(),
            SizedBox(
              width: 32.w,
            ),
            widget,
            SizedBox(
              width: 24,
            ),
          ],
        ),
      ),
    );
  }
}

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
        5: FlexColumnWidth(0.5),
      },
      children: [
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Product Name',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Serial Number',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Issue Date',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Warranty Left',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Status',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
            ),
            SizedBox(),
          ],
        ),
      ],
    );
  }
}
