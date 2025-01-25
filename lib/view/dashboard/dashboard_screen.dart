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

    return userProfileProvider.pressViewALl
        ? UserProfileScreen()
        : Scaffold(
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
                  Align(
                      alignment: Alignment.topLeft,
                      child: Text("User Management",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 20.sp,
                                  color: Color(0xff070707),
                                  fontWeight: FontWeight.w800))),
                  Container(
                    width: double.infinity,
                    height: 250,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: CupertinoColors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        ProductDetailsHeader(
                            text1: "User Name",
                            widget: Text("Action"),
                            text2: "E-mail",
                            text3: "Active Batteries",
                            text4: "Warranty Left"),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              final user = userProfileProvider.userData[index];
                              final batteries = user['battary'] as List;
                              final activeBatteries = batteries
                                  .where((b) => b['Status'] == 'Active')
                                  .length;
                              final inactiveBatteries = batteries
                                  .where((b) => b['Status'] != 'Active')
                                  .length;
                              return ProductDetails(
                                text1: user['name'],
                                text2: user['email'],
                                text3: "$activeBatteries",
                                text4: "$inactiveBatteries",
                                icon1: Icons.visibility_outlined,
                                iconColor1: Color(0xFF4A4C56),
                                icon2: Icons.delete_forever_outlined,
                                iconColor2: Color(0xFFEB3D4D),
                                onTapView: () {},
                                onTapDelete: () {},
                              );
                            },
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            userProfileProvider.viewAllPress();
                            //allWarrantyProvider.setBattery(index);
                          },
                          child: Align(
                              alignment: Alignment.bottomRight,
                              child: Transform.translate(
                                offset: Offset(0, 9),
                                child: Text(
                                  "View All",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: Color(0xff777980),
                                          fontSize: 12.sp,
                                          decoration: TextDecoration.underline),
                                ),
                              )),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 32.h,
                  ),
                  Align(
                      alignment: Alignment.topLeft,
                      child: Text("Warranty Management",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 20.sp,
                                  color: Color(0xff070707),
                                  fontWeight: FontWeight.w800))),
                  Container(
                    width: double.infinity,
                    height: 250,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: CupertinoColors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        ProductDetailsHeader(
                            text1: "Product Name",
                            widget: Text("Action"),
                            text2: "Serial Number",
                            text3: "Issue Date",
                            text4: "Warranty Left"),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              final battery =
                                  allWarrantyProvider.batteryData[index];
                              return ProductDetails(
                                text1: battery["Product Name"],
                                text2: battery["Serial Number"],
                                text3: battery["Serial Number"],
                                text4: battery["Warranty Left"],
                                icon1: Icons.visibility_outlined,
                                iconColor1: Color(0xFF4A4C56),
                                icon2: Icons.delete_forever_outlined,
                                iconColor2: Color(0xFFEB3D4D),
                                onTapView: () {},
                                onTapDelete: () {},
                              );
                            },
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            //allWarrantyProvider.deleteBattery(index);
                          },
                          child: Align(
                              alignment: Alignment.bottomRight,
                              child: Transform.translate(
                                offset: Offset(0, 9),
                                child: Text(
                                  "View All",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: Color(0xff777980),
                                          fontSize: 12.sp,
                                          decoration: TextDecoration.underline),
                                ),
                              )),
                        ),
                      ],
                    ),
                  ),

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
