import 'package:battary_warranty_dashboard/view/warranty_management/registration_request_detail_screen.dart';
import 'package:battary_warranty_dashboard/view/warranty_management/warrenty_request_details_screen.dart';
import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../view_models/dashboard_menu_provider.dart';
import '../view_models/registration_request_provider.dart';

class MyTileCard extends StatelessWidget {
  final String imgPath;
  final String titleName;
  final String titleDescription;
  final String timeUpdate;
  final String eventType;
  final String userId;

  const MyTileCard({
    super.key,
    required this.imgPath,
    required this.titleName,
    required this.titleDescription,
    required this.timeUpdate,
    required this.eventType,
    required this.userId
  });

  @override
  Widget build(BuildContext context) {
    final registrationRequestProvider=context.watch<RegistrationRequestProvider>();
    final warentyRequestProvider=context.watch<WarentyRequestProvider>();

    return Padding(
      padding: const EdgeInsets.all(4),
      child: GestureDetector(
        onTap: (){

          if(eventType == "BATTERY_REQUEST"){
            registrationRequestProvider.registrationWarrantyDetail(
              int.tryParse(userId) ?? 0, // Converts userId to int, defaults to 0 if conversion fails
            );
            Provider.of<DashboardMenuProvider>(
              context,
              listen: false,
            ).setSelectedIndex(7);

          }
          if(eventType == "WARRANTY_REQUEST"){
            warentyRequestProvider.warrantRequestDetail(
              int.tryParse(userId) ?? 0, // Converts userId to int, defaults to 0 if conversion fails
            );
            Provider.of<DashboardMenuProvider>(
              context,
              listen: false,
            ).setSelectedIndex(8);

          }
        },
        child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Color(0xFFECEFF3))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: CircleAvatar(
                    radius: 36.r,
                    backgroundImage: imgPath.startsWith('http')
                        ? NetworkImage(imgPath) as ImageProvider
                        : AssetImage(imgPath) as ImageProvider,
                    onBackgroundImageError: (_, __) {
                      debugPrint("Error loading image: $imgPath");
                    },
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
             ),
      )
    );
  }
}
