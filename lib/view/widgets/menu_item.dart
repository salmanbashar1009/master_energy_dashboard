import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuItem extends StatelessWidget {
   MenuItem({super.key, required this.imagePath, required this.title, this.isSelected = false});

  final String imagePath;
  final String title;
   bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 8),
      child: ListTile(
          leading: SizedBox(width:24,height: 24, child: Image.asset(imagePath,fit: BoxFit.contain,)),
      title: Text(title,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: const Color(0xFF1F1F1F)
      ),)),
    );
  }
}

