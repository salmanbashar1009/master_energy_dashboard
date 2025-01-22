import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';

class WarrantyDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  const WarrantyDetailScreen({super.key, this.battary});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 15.h),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      allWarrantyProvider.toggleDetailsShow();
                    },
                    icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                  ),
                  RichText(
                      text: TextSpan(children: [
                    TextSpan(
                      text: "Warranty Management",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14.sp,
                          color: Color(0xffA5A5AB),
                          fontWeight: FontWeight.w600),
                    ),
                    TextSpan(
                        text: "/ Warranty Details",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1D1F2C),
                            ))
                  ])),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Image.asset(
                    'assets/images/motor.png',
                    height: 312,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        allWarrantyProvider.singleBattery?['Product Name'] ??
                            "Unknown Product",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 24.sp,
                            color: Color(0xff1D1F2C),
                            fontWeight: FontWeight.w900),
                      ),
                      SizedBox(height: 16.h),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Serial Number: ',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff4A4C56),
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            TextSpan(
                              text: allWarrantyProvider
                                      .singleBattery?['Serial Number'] ??
                                  'N/A',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Color(0xff070707),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Warranty Left: ',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff4A4C56),
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            TextSpan(
                              text:
                                  "${allWarrantyProvider.singleBattery?['Warranty Left']} months",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Color(0xff070707),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 45.h),
                      Text(
                        "Remaining Warranty (12-month warranty)",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff070707),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "${allWarrantyProvider.singleBattery['Warranty Left']} months remaining",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xffE11E1B),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.3,
                        child: LinearProgressIndicator(
                          color: Color(0xff72CE9D),
                          minHeight: 15,
                          borderRadius: BorderRadius.circular(20),
                          value: 0.9,
                          backgroundColor: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 48.h),
                      Row(
                        children: [
                          ClipOval(
                            child: Image.asset(
                              "assets/images/user1.png",
                              width: 50,
                            ),
                          ),
                          SizedBox(width: 17.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Robert Fox (user)",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: Color(0xff1D1F2C),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                "Email: robar@gmail.com",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Color(0xff1D1F2C),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text("${allWarrantyProvider.singleBattery['Status']} months remaining")

                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      allWarrantyProvider.singleBattery['Status'] =="Expired"
                          ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    "Do you want to confirm the registration?"),

                                SizedBox(height: 20.h,),
                                Row(
                                  children: [
                                    OutlinedButton(
                                        onPressed: () {},
                                        child: Row(
                                          children: [
                                            Icon(Icons.check),
                                            Text("Approve")
                                          ],
                                        )),
                                    SizedBox(width: 10,),
                                    OutlinedButton(
                                        onPressed: () {},
                                        child: Row(
                                          children: [
                                            Icon(Icons.crop_square_sharp),
                                            Text("Expired")
                                          ],
                                        ))
                                  ],
                                )
                              ],
                            )
                          : Text("")
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
