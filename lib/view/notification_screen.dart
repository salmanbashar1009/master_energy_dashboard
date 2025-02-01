import 'package:battary_warranty_dashboard/Utils/tile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../view_models/notification_provider.dart';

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

            Text("Notifications",style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: Color(0xFF1D1F2C),
              fontWeight: FontWeight.w500
            ),),
            SizedBox(
              height: 18.h,
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r)
                ),
                child: Consumer<NotificationProvider>(
                  builder: (BuildContext context, notificationProvider, Widget? child) {
                    // Check if notifications are null or empty
                    if (notificationProvider.notification == null) {
                      return Center(child: CircularProgressIndicator()); // Show a loading indicator
                    }

                    if (notificationProvider.notification!.isEmpty) {
                      return Center(child: Text("No notifications available"));
                    }

                    return ListView.builder(
                      itemCount: notificationProvider.notification!.length,
                      itemBuilder: (context, index) {
                        final notification = notificationProvider.notification?[index];

                        return MyTileCard(
                          imgPath: (notification?.image != null && notification!.image!.startsWith('http'))
                              ? notification!.image!
                              : "assets/images/user1.png",
                          titleName: notification?.title ?? "No Title",
                          titleDescription: notification?.message ?? "No Description",
                          timeUpdate: notification?.data?.purchaseDate ?? "N/A",
                          eventType: notification?.eventType ?? "N/A",
                          userId: notification?.data?.userId ?? "N/A",
                        );
                      },
                    );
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
