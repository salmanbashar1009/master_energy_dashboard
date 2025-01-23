import 'package:flutter/cupertino.dart';

class BodyHeader extends StatelessWidget {
  const BodyHeader({super.key, required this.text1, required this.widget, required this.text2, required this.text3, required this.text4});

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
            Expanded(child: Text(text1)),
            Spacer(),
            Spacer(),
            Spacer(),
            SizedBox(
              width: 16,
            ),
            Expanded(child: Text(text2)),
            Spacer(),
            Expanded(child: Text(text3)),
            SizedBox(
              width: 30,
            ),
            Spacer(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(text4),
              ),
            ),
            Spacer(),
            SizedBox(
              width: 32,
            ),

            Expanded(child: widget),
            SizedBox(
              width: 24,
            ),

          ],
        ),
      ),
    );
  }
}


