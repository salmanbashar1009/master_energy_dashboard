import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WarrentyRequestDetailsScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  const WarrentyRequestDetailsScreen({super.key, this.battary});

  @override
  Widget build(BuildContext context) {
    final warentyRequestProvider = context.watch<WarentyRequestProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
      child: Column(
        children: [
          SizedBox(
            height: 36.h,
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              "Warranty Details",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Color(0xff1D1F2C), fontSize: 24.sp),
            ),
          ),
          SizedBox(
            height: 16.h,
          ),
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
              ),
              SizedBox(
                width: 22.w,
              ),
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
                            text:
                                "${warentyRequestProvider.warranty?.serialNumber}",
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
                    SizedBox(
                      height: 36.h,
                    ),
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
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text:
                                      "${warentyRequestProvider.warranty?.user?.name}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 16.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )),
                            ])),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: "Email: ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 16.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )),
                              TextSpan(
                                  text:
                                      " ${warentyRequestProvider.warranty?.user?.email}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w400,
                                      ))
                            ])),

                            // Text("${allWarrantyProvider.singleBattery['Status']} months remaining")
                          ],
                        )
                      ],
                    ),
                    SizedBox(
                      height: 50.h,
                    ),

                    TextField(
                      decoration: InputDecoration(
                        fillColor: Color(0xffFFFFFF),
                        hintText: "Enter months",
                        hintStyle: TextStyle(
                            color: Color(0xffD2D2D5),
                            fontWeight: FontWeight.w400,
                            fontSize: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: Color(0xffDFE1E7)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: Color(0xffDFE1E7)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: Color(0xffDFE1E7)),
                        ),
                      ),
                    ),

                    SizedBox(height: 50.h),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Update Warranty Status",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  color: Color(0xff000000),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  warentyRequestProvider.warrantyRequstAccept(
                                      warentyRequestProvider.warranty!.id!);
                                },
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: constraints.maxWidth * 0.08, // Responsive vertical padding
                                        horizontal: constraints.maxWidth * 0.15, // Responsive horizontal padding
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50), // Fixed but reasonable border radius
                                        color: Color(0xffECFAF2),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.check,
                                            color: Color(0xff00B96B),
                                            size: constraints.maxWidth * 0.08, // Responsive icon size
                                          ),
                                          SizedBox(width: constraints.maxWidth * 0.05), // Responsive spacing
                                          Flexible(
                                            child: Text(
                                              "Approve",
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                  color: Color(0xff067647),
                                                  fontSize: constraints.maxWidth * 0.07, // Responsive font size
                                                  fontWeight: FontWeight.w400),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            SizedBox(width: 10), // Small spacing remains fixed
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  warentyRequestProvider.warrantyRequstReject(
                                      warentyRequestProvider.warranty!.id!);
                                },
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: constraints.maxWidth * 0.08,
                                        horizontal: constraints.maxWidth * 0.15,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: Color(0xffFFEDED),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/icons/reject.png",
                                            color: Color(0xffFF0000),
                                            height: constraints.maxWidth * 0.08,
                                            width: constraints.maxWidth * 0.08,
                                          ),
                                          SizedBox(width: constraints.maxWidth * 0.05),
                                          Flexible(
                                            child: Text(
                                              "Reject",
                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                  color: Color(0xffFF6161),
                                                  fontSize: constraints.maxWidth * 0.07,
                                                  fontWeight: FontWeight.w400),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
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
