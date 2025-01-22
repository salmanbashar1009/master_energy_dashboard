import 'package:battary_warranty_dashboard/Utils/tile_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFECEFF3),
      child: Padding(
        padding: EdgeInsets.all(40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Notifications"),
            SizedBox(
              height: 18.h,
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20.r)
                ),
                child: ListView.builder(
                  itemCount: 15,
                  itemBuilder:(context,index){
                    return MyTileCard(imgPath: "assets/images/user1.png", titleName: "Mr. John", titleDescription: "Master Energy Battery", timeUpdate: "11 jan 2025");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
