import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTileCard extends StatelessWidget {
  final String imgPath;
  final String titleName;
  final String titleDescription;
  final String timeUpdate;

  const MyTileCard({
    super.key,
    required this.imgPath,
    required this.titleName,
    required this.titleDescription,
    required this.timeUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Color(0xFFECEFF3))),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:  EdgeInsets.only(top: 5.h),
                child: CircleAvatar(
                  radius: 36.r,
                  backgroundImage: AssetImage(imgPath),
                ),
              ),
              SizedBox(width: 24.w,),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleName,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Color(0xFF141416)),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    titleDescription,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Color(0xFF777E90), fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    timeUpdate,
                    style: GoogleFonts.inter(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF777E90),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
     )
    );
  }
}
