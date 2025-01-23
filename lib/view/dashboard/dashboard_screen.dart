import 'package:battary_warranty_dashboard/view/dashboard/widget/user_count_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/user_profile_provider.dart';
import '../UserProfile/user_profile_screen.dart';
import '../UserProfile/widgets/body_header.dart';
import '../UserProfile/widgets/product_info.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final userProfileProvider = context.watch<UserProfileProvider>();

    return userProfileProvider.pressViewALl ?UserProfileScreen():Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
            UserCountWidget(),
            SizedBox(
              height: 20,
            ),
            Expanded(child: UserProfileScreen()),
            SizedBox(
              height: 32.h,
            ),
            Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Warranty Management",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 20.sp,
                    color: Color(0xff070707),
                    fontWeight: FontWeight.w800
                ) )),
            Container(
              width: double.infinity,
              height: 344,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20)
              ),

              child: Column(
                children: [
                  BodyHeader(text1: "Product Name",
                      widget: Text("Action"),
                      text2: "Serial Number",
                      text3: "Issue Date",
                      text4: "Warranty Left"),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        final battery = allWarrantyProvider.batteryData[index];
                        return ProductInfo(text1:  battery["Product Name"],
                            text2:  battery["Serial Number"],
                            text3: battery["Serial Number"],
                            text4: battery["Warranty Left"],
                            icon1: Icons.visibility_outlined,
                            iconColor1: Color(0xFF4A4C56),
                            icon2: Icons.delete_forever_outlined,
                            iconColor2: Color(0xFFEB3D4D));
                      },
                    ),
                  )
                ],
              ),
            ),

            // Expanded(
            //     child: ListView.builder(
            //         shrinkWrap: true,
            //         physics: NeverScrollableScrollPhysics(),
            //         itemCount: 5,
            //         itemBuilder: (context, index) {
            //           final battery = allWarrantyProvider.batteryData[index];
            //           return Padding(
            //             padding: EdgeInsets.symmetric(vertical: 6.h),
            //             child: Container(
            //               padding: EdgeInsets.symmetric(vertical: 16.h),
            //               decoration: BoxDecoration(
            //                 borderRadius: BorderRadius.circular(12.r),
            //                 border: Border(
            //                   bottom: BorderSide(
            //                     color: Colors.grey.withOpacity(0.3),
            //                     width: 1.w,
            //                   ),
            //                 ),
            //               ),
            //               child: Row(
            //                 mainAxisAlignment: MainAxisAlignment.start,
            //                 children: [
            //                   Expanded(
            //                     child: Text(
            //                       battery["Product Name"] ?? "N/A",
            //                       textAlign: TextAlign
            //                           .left, // or TextAlign.left, TextAlign.right, etc.
            //                     ),
            //                   ),
            //                   Expanded(
            //                     child: Text(
            //                       battery["Serial Number"] ?? "N/A",
            //                       textAlign: TextAlign.left,
            //                     ),
            //                   ),
            //                   Expanded(
            //                     child: Text(
            //                       "${battery["Warranty Left"]} months",
            //                       textAlign: TextAlign.left,
            //                     ),
            //                   ),
            //                   Expanded(
            //                     child: Row(
            //                       children: [
            //                         ClipOval(
            //                           child: Container(
            //                             height: 6,
            //                             width: 6,
            //                             decoration: BoxDecoration(
            //                               color: battery["Status"] == "Active"
            //                                   ? Colors.green
            //                                   : Colors.red,
            //                             ),
            //                           ),
            //                         ),
            //                         SizedBox(width: 7),
            //                         Text(
            //                           battery["Status"] ?? "N/A",
            //                           textAlign: TextAlign.left,
            //                         ),
            //                       ],
            //                     ),
            //                   ),
            //                   Row(
            //                     children: [
            //                       GestureDetector(
            //                         onTap: () {
            //                           allWarrantyProvider.toggleDetailsShow();
            //                           allWarrantyProvider.setBattery(index);
            //                         },
            //                         child: Container(
            //                           padding: const EdgeInsets.all(5),
            //                           decoration: BoxDecoration(
            //                             color: const Color(0xffE9E9EA),
            //                             borderRadius:
            //                                 BorderRadius.circular(12.r),
            //                           ),
            //                           child:
            //                               Icon(Icons.remove_red_eye, size: 15),
            //                         ),
            //                       ),
            //                       SizedBox(width: 5),
            //                       GestureDetector(
            //                         onTap: () {
            //                           allWarrantyProvider.deleteBattery(index);
            //                         },
            //                         child: Container(
            //                           padding: const EdgeInsets.all(5),
            //                           decoration: BoxDecoration(
            //                             color: const Color(0xffE9E9EA),
            //                             borderRadius:
            //                                 BorderRadius.circular(8.r),
            //                           ),
            //                           child: Icon(Icons.delete,
            //                               color: Colors.red, size: 15),
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                 ],
            //               ),
            //             ),
            //           );
            //         })),
          ],
        ),
      ),
    );
  }
}
