import 'package:battary_warranty_dashboard/view_models/datePicker_provider.dart';
import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/dashboard_menu_provider.dart';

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
                      "${warentyRequestProvider.selectedWarranty?.battery?.name ?? ""}",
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
                                "${warentyRequestProvider.selectedWarranty?.battery?.serialNumber ?? ""}",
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
                                "${warentyRequestProvider.selectedWarranty?.battery?.purchaseDate ?? ""}",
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
                                      "${warentyRequestProvider.selectedWarranty?.battery?.status ?? ""}",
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
                                      "${warentyRequestProvider.selectedWarranty?.user?.name ?? ""}",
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

// you work here date pick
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
// you work here

                    SizedBox(height: 48.h),

                    SizedBox(
                      height: 20,
                    ),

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
                                onTap: () async {
                                  int? warrantyId = warentyRequestProvider
                                      .selectedWarranty?.id;
                                  if (warrantyId != null) {
                                    // Show Confirmation Dialog before approving
                                    bool confirmApprove = await showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: Row(
                                            children: [
                                              Icon(Icons.info,
                                                  color: Colors.blue),
                                              SizedBox(width: 8),
                                              Text("Confirm Approval"),
                                            ],
                                          ),
                                          content: Text(
                                              "Are you sure you want to approve this warranty request?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop(
                                                    false); // Cancel approval
                                              },
                                              child: Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Provider.of<
                                                    DashboardMenuProvider>(
                                                  context,
                                                  listen: false,
                                                ).setSelectedIndex(2);
                                              },
                                              child: Text("Approve",
                                                  style: TextStyle(
                                                      color: Colors.green)),
                                            ),
                                          ],
                                        );
                                      },
                                    );

                                    // If user confirms, proceed with approval
                                    if (confirmApprove == true) {
                                      await warentyRequestProvider
                                          .warrantyRequstAccept(warrantyId);

                                      // Show Success Alert Dialog after approval
                                      if (context.mounted) {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Row(
                                                children: [
                                                  Icon(Icons.check_circle,
                                                      color: Colors.green),
                                                  SizedBox(width: 8),
                                                  Text("Approval Successful"),
                                                ],
                                              ),
                                              content: Text(
                                                  "The warranty request has been approved successfully."),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop(
                                                        true); // Confirm rejection
                                                    Provider.of<
                                                        DashboardMenuProvider>(
                                                      context,
                                                      listen: false,
                                                    ).setSelectedIndex(2);
                                                  },
                                                  child: Text("OK"),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      }
                                    }
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 60),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(99),
                                    color: Color(0xffECFAF2),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/icons/check.png",
                                        height: 12,
                                        width: 12,
                                        color: Color(0xff00B96B),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        "Approve",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Color(0xff067647),
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () async {
                                //debugPrint("\n\n warrenty request Id ${"${warentyRequestProvider.selectedWarranty?.battery?.name ?? ""}",}");
                                int? warrantyId =
                                    warentyRequestProvider.selectedWarranty?.id;
                                if (warrantyId != null) {
                                  // Show Confirmation Dialog before rejecting
                                  bool confirmReject = await showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: Row(
                                          children: [
                                            Icon(Icons.warning_amber_rounded,
                                                color: Colors.red),
                                            SizedBox(width: 8),
                                            Text("Confirm Rejection"),
                                          ],
                                        ),
                                        content: Text(
                                            "Are you sure you want to reject this warranty request?"),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context).pop(
                                                  true); // Confirm rejection
                                              Provider.of<
                                                  DashboardMenuProvider>(
                                                context,
                                                listen: false,
                                              ).setSelectedIndex(2);
                                            },
                                            child: Text("Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context).pop(
                                                  true); // Confirm rejection
                                              Provider.of<
                                                  DashboardMenuProvider>(
                                                context,
                                                listen: false,
                                              ).setSelectedIndex(2);
                                            },
                                            child: Text("Reject",
                                                style: TextStyle(
                                                    color: Colors.red)),
                                          ),
                                        ],
                                      );
                                    },
                                  );

                                  // If user confirms, proceed with rejection
                                  if (confirmReject == true) {
                                    await warentyRequestProvider
                                        .warrantyRequstReject(warrantyId);
                                    // Show Success Alert Dialog after rejection
                                    if (context.mounted) {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Row(
                                              children: [
                                                Icon(Icons.cancel,
                                                    color: Colors.red),
                                                SizedBox(width: 8),
                                                Text("Request Rejected"),
                                              ],
                                            ),
                                            content: Text(
                                                "The warranty request has been rejected successfully."),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context)
                                                      .pop(); // Close dialog
                                                },
                                                child: Text("OK"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    }
                                  }
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 60),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(99),
                                  color: Color(0xffFFEDED),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/icons/reject.png",
                                      color: Color(0xffFF0000),
                                      height: 12,
                                      width: 12,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Reject",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Color(0xffFF6161),
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    ),
                                  ],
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
