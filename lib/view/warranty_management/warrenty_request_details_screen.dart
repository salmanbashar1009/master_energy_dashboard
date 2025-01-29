import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';

class WarrentyRequestDetailsScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  const WarrentyRequestDetailsScreen({super.key, this.battary});

  @override
  Widget build(BuildContext context) {
    final warentyRequestProvider = context.watch<WarentyRequestProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 15.h),
      child: Column(

        children: [

          SizedBox(height: 36.h,),
          Align(
            alignment: Alignment.topLeft,

            child: Text("Warranty Details",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Color(0xff1D1F2C),
                fontSize: 24.sp
            ),),
          ),
          SizedBox(height: 16.h,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Expanded(
                flex: 2,
                child: Image.asset(
                  alignment: Alignment.topLeft,
                  'assets/images/motor.png',
                  height: 400.h,
                  width: 482.w,
                ),
              ),SizedBox(width: 22.w,),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${warentyRequestProvider.warranty?.battery?.name}",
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
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:  "${warentyRequestProvider.warranty?.serialNumber}",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w500,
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
                            text: 'Issue Date: ',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff4A4C56),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            "${warentyRequestProvider.warranty?.battery?.purchaseDate}",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 36.h,),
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
                            RichText(text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: "${warentyRequestProvider.warranty?.user?.name}",
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontSize: 16.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )

                                  ),

                                ]
                            )),
                            RichText(text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: "Email: ",
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontSize: 16.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )

                                  ),
                                  TextSpan(
                                      text: " ${warentyRequestProvider.warranty?.user?.email}",
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontSize: 14.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w400,
                                      )

                                  )
                                ]
                            )),


                            // Text("${allWarrantyProvider.singleBattery['Status']} months remaining")

                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 50.h,),

                    Text(
                      "Remaining Warranty (12-month warranty)",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff000000),
                        fontWeight: FontWeight.w400,
                      ),
                    ),


                    SizedBox(height: 12.h),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25,
                      child: LinearProgressIndicator(
                        color: Color(0xffED7876),
                        minHeight: 16.h,
                        borderRadius: BorderRadius.circular(20),
                        value: 0.2,
                        backgroundColor: Color(0xffE9E9EA),
                      ),
                    ),


                    SizedBox(height: 48.h),

                    SizedBox(
                      height: 20,
                    ),
                    // allWarrantyProvider.singleBattery['Status'] =="Expired"
                    //     ?
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Update Warranty Status",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Color(0xff000000),
                            fontSize: 16,
                            fontWeight: FontWeight.w500
                        ),),

                        SizedBox(height: 20.h,),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 12,horizontal:60 ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(99),
                                  color: Color(0xffECFAF2)
                              ),child:  Row(
                              children: [
                                Icon(Icons.check,color: Color(0xff00B96B),),
                                Text("Approve",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Color(0xff067647),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400
                                ),)
                              ],
                            ),
                            ),
                            SizedBox(width: 10,),

                            Container(
                              padding: EdgeInsets.symmetric(vertical: 12,horizontal:60 ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(99),
                                  color: Color(0xffFFEDED)
                              ),child:  Row(
                              children: [
                                Icon(Icons.crop_square_sharp,color: Color(0xffFF0000),),
                                Text("Expired",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Color(0xffFF6161),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400
                                ),)
                              ],
                            ),
                            ),

                          ],
                        )
                      ],
                    )
                    // : Text("")
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
