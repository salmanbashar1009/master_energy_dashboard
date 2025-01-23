import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/user_profile_provider.dart';
import '../UserProfile/user_profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final userProfileProvider = context.watch<UserProfileProvider>();


    return Scaffold(
      backgroundColor: Color(0xffF6F7F8),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: Column(
          children: [

            SizedBox(
              height: 20.h,
            ),
            Row(
              // mainAxisAlignment: MainAxisAlignmen,
              children: [
                Container(
                  padding:
                      EdgeInsets.only(left: 24, top: 24, right: 30, bottom: 24),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text("${allWarrantyProvider.batteryData.length}",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32,
                        color: Color(0xff1F1F1F)
                      ),),
                      SizedBox(
                        height: 8.h,
                      ),
                      Row(
                        children: [
                      Image.asset('assets/images/inactive.png',width: 20,height: 20,),
                          SizedBox(
                            width: 8.w,
                          ),
                          Text("Total Batteries",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F)
                          ),)
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 32.w,
                ),
                Container(
                  padding:
                      EdgeInsets.only(left: 24, top: 24, right: 30, bottom: 24),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${allWarrantyProvider.allActiveBatteries}",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 32,
                          color: Color(0xff1F1F1F)
                      ),),
                      SizedBox(
                        height: 8.h,
                      ),
                      Row(
                        children: [
                          Image.asset('assets/images/active.png',width: 20,height: 20,),

                          SizedBox(
                            width: 8.w,
                          ),
                          Text("Active Batteries",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F)
                          ),)
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 32.w,
                ),
                Container(
                  padding:
                      EdgeInsets.only(left: 24, top: 24, right: 30, bottom: 24),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text("${userProfileProvider.totalUser}",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 32,
                          color: Color(0xff1F1F1F)
                      ),),
                      SizedBox(
                        height: 8.h,
                      ),
                      Row(
                        children: [
                          Image.asset('assets/images/profile.png',width: 20,height: 20,),

                          SizedBox(
                            width: 8.w,
                          ),
                          Text("Active User ",style:Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F)
                          ),)
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),   SizedBox(height: 20,),
            Expanded(child: UserProfileScreen()),
            SizedBox(height:32.h ,),
            Align(
                alignment: Alignment.topLeft,
                child: Text("Warranty Management",style:TextStyle(fontSize: 20,color: Color(0xff070707)),)),
            Transform.translate(
              offset: Offset(-1, 0),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 16.h,
                ),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: const Color(0xffE9E9EA),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                       Expanded(
                         child: Text("Product Name",
                         textAlign: TextAlign.left,),
                       ),
                       Expanded(
                         child: Text("Serial Number",
                           textAlign: TextAlign.left,),
                       ),
                       Expanded(
                         child: Text("Warranty Left",
                           textAlign: TextAlign.center,),
                       ),
                      Expanded(
                        child: Text("Status",
                          textAlign: TextAlign.right,),
                      ),
                      Expanded(
                        child: Text("Action",
                          textAlign: TextAlign.right,),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      final battery = allWarrantyProvider.batteryData[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 6.h),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border(
                              bottom: BorderSide(
                                color: Colors.grey.withOpacity(0.3),
                                width: 1.w,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  battery["Product Name"] ?? "N/A",
                                    textAlign: TextAlign.left, // or TextAlign.left, TextAlign.right, etc.
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  battery["Serial Number"] ?? "N/A",
                                  textAlign: TextAlign.left,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "${battery["Warranty Left"]} months",
                                  textAlign: TextAlign.left,
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  children: [
                                    ClipOval(
                                      child: Container(
                                        height: 6,
                                        width: 6,
                                        decoration: BoxDecoration(
                                          color: battery["Status"] == "Active"
                                              ? Colors.green
                                              : Colors.red,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 7),
                                    Text(battery["Status"] ?? "N/A",
                                      textAlign: TextAlign.left,),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      allWarrantyProvider.toggleDetailsShow();
                                      allWarrantyProvider.setBattery(index);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffE9E9EA),
                                        borderRadius:
                                            BorderRadius.circular(12.r),
                                      ),
                                      child:
                                          Icon(Icons.remove_red_eye, size: 15),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  GestureDetector(
                                    onTap: () {
                                      allWarrantyProvider.deleteBattery(index);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffE9E9EA),
                                        borderRadius:
                                            BorderRadius.circular(12.r),
                                      ),
                                      child: Icon(Icons.delete,
                                          color: Colors.red, size: 15),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    })),


          ],
        ),
      ),
    );
  }
}
