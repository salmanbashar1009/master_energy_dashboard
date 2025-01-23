import 'package:flutter/material.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.text1, required this.text2, required this.text3, required this.text4,this.text5 = "", required this.icon1, required this.iconColor1, required this.icon2, required this.iconColor2,required this.onTapView,required this.onTapDelete});

  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final String text5;
  final IconData icon1;
  final IconData icon2;
  final Color iconColor1;
  final Color iconColor2;
  final VoidCallback onTapView;
  final VoidCallback onTapDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFE9E9EA),

            ),
          )
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(child: Text(text1)),

            Expanded(child: Text(text2)),

            Expanded(child: Text(text3)),

            Expanded(child: Text(text4)),
            Text(text4),
            Wrap(
              children: [
                buildIconContainer(icon1,iconColor1,onTapView),
                SizedBox(width: 10,),
                buildIconContainer(icon2,iconColor2,onTapDelete),
              ],
            ),

          ],
        ),
      ),
    );
  }

  GestureDetector buildIconContainer(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(
                    8),
              ),
              child: Center(child:  Icon(
                  icon,color: color, size: 16)),
            ),
    );
  }


}