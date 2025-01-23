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

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 15.h),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Row(
              children: [
               GestureDetector(

                      onTap:() {
                        allWarrantyProvider.toggleDetailsShow();
                      } ,
                      child: Icon(Icons.arrow_back_ios, color: Colors.black,size: 14.sp,)),

                SizedBox(width: 6.w,),
                RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: "Warranty Management ",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Color(0xffA5A5AB),
                            fontWeight: FontWeight.w600),
                      ),
                      TextSpan(
                          text: "/ Warranty Details",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Color(0xff1D1F2C),
                          ))
                    ])),
              ],
            ),
          ),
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
                      allWarrantyProvider.singleBattery['Product Name'] ??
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
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: allWarrantyProvider
                                .singleBattery['Serial Number'] ??
                                'N/A',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w900,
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
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                            "${allWarrantyProvider.singleBattery['Warranty Left']} months",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w900,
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
                        color: Color(0xff000000),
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
                      width: MediaQuery.of(context).size.width * 0.25,
                      child: LinearProgressIndicator(
                        color: Color(0xff72CE9D),
                        minHeight: 16.h,
                        borderRadius: BorderRadius.circular(20),
                        value: 0.5,
                        backgroundColor: Color(0xffE9E9EA),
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
                            RichText(text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Robert Fox ",
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 16.sp,
                                    color: Color(0xff1D1F2C),
                                    fontWeight: FontWeight.w500,
                                  )

                                ),
                                TextSpan(
                                    text: "(user) ",
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 14.sp,
                                      color: Color(0xff1D1F2C),
                                      fontWeight: FontWeight.w400,
                                    )

                                )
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
                                      text: " robar@gmail.com ",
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
    );
  }
}
