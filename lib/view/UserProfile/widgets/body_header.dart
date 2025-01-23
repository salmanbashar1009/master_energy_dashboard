import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BodyHeader extends StatelessWidget {
  const BodyHeader(
      {super.key,
      required this.text1,
      required this.widget,
      required this.text2,
      required this.text3,
      required this.text4,
      this.text5 = ""
      });

  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final String text5;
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
            Text(text5),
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
