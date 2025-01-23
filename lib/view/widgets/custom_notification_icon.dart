
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CustomNotificationIcon extends StatelessWidget {
  const CustomNotificationIcon({super.key,});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardMenuProvider>();
    return GestureDetector(
      onTap: (){
        provider.toggleNotificationContent();
        Provider.of<DashboardMenuProvider>(context, listen: false)
            .setSelectedIndex(3);
      },
      child: Container(
          width: 30,
          height: 30,
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
              shape: BoxShape.circle, border: Border.all(color: Colors.grey)),
          child: Stack(children: [
            ClipOval(
              child: Image.asset(
                'assets/icons/notification_fill.png',
                width: 18,
                height: 18,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: 8.7,
              top: 3.4,
              width: 5,
              height: 5,
              //alignment: Alignment.topRight,
              child: Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // color: user["isRead"] == true
                  //     ? Color(0XFFE9E9EA)
                  color: Color(0XFFFF4D4D),
                  border: Border.all(
                    color: Colors.white,
                    // strokeAlign: 2,
                    width: 0,
                  ),
                ),
              ),
            ),
          ])),
    );
  }
}
