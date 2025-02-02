import 'package:battary_warranty_dashboard/view_models/datePicker_provider.dart';
import 'package:battary_warranty_dashboard/view_models/warenty_request_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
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
          OverflowBar(
            alignment: MainAxisAlignment.start, // Align children to the left
            children: [
              Icon(
                Icons.arrow_back_ios_new_outlined,
                size: 16,
              ),
              SizedBox(
                width: 5,
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.black, // Default text color
                    fontSize: 16, // Default font size
                  ),
                  children: [
                    TextSpan(
                      text: 'Warranty Management ',
                      style: TextStyle(
                        fontSize: 14,

                        fontWeight: FontWeight.w400, // Bold style for "Hello"
                        color: Color(0xffA5A5AB), // Blue color for "Hello"
                      ),
                    ),
                    TextSpan(
                      text: '/ Warranty Details.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400, // Bold style for "Hello"
                        color:
                            Color(0xff1D1F2C), // Red color for the second part
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 38,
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
            height: 16,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                warentyRequestProvider.selectedWarranty!.battery!.image ?? "",
                width: 250,
                height: 270,
                fit: BoxFit.cover,
                loadingBuilder:
                    (context, child, loadingProgress) {
                  if (loadingProgress == null)
                    return child; // Image is fully loaded
                  return Center(
                    child: CircularProgressIndicator(
                      value:
                      loadingProgress.expectedTotalBytes !=
                          null
                          ? loadingProgress
                          .cumulativeBytesLoaded /
                          (loadingProgress
                              .expectedTotalBytes ??
                              1)
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons
                      .error); // Show an error icon if the image fails to load
                },
              ),
              // Expanded(
              //   flex: 2,
              //   child: Image(
              //     image: warentyRequestProvider.selectedWarranty?.battery?.image != null &&
              //         (warentyRequestProvider.selectedWarranty!.battery!.image!.startsWith('http'))
              //         ? NetworkImage(warentyRequestProvider.selectedWarranty!.battery!.image!)
              //         : AssetImage(warentyRequestProvider.selectedWarranty?.battery?.image ?? "assets/images/default.png") as ImageProvider,
              //     errorBuilder: (context, error, stackTrace) {
              //       debugPrint(" Error loading image: ${warentyRequestProvider.selectedWarranty?.battery?.image}");
              //       return Image.asset("assets/images/default.png"); // Fallback image
              //     },
              //     fit: BoxFit.cover,
              //     height: 270,
              //   ),
              // ),

              SizedBox(
                width: 22.w,
              ),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${warentyRequestProvider.selectedWarranty!.serialNumber ?? ""}",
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
                            text: DateFormat('yyyy-MM-dd').format(
                              warentyRequestProvider.selectedWarranty?.battery
                                      ?.purchaseDate is DateTime
                                  ? warentyRequestProvider.selectedWarranty
                                      ?.battery?.purchaseDate as DateTime
                                  : DateTime.now(),
                            ),
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w400,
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
                        CircleAvatar(
                          radius: 36.r,
                          backgroundImage: warentyRequestProvider.selectedWarranty?.user?.image != null &&
                              warentyRequestProvider.selectedWarranty!.user!.image!.startsWith('http')
                              ? NetworkImage(warentyRequestProvider.selectedWarranty!.user!.image!) as ImageProvider
                              : const AssetImage('assets/default_avatar.png') as ImageProvider, // Ensure a default image

                          onBackgroundImageError: (_, __) {
                            debugPrint("Error loading image: ${warentyRequestProvider.selectedWarranty?.user?.image}");
                          },
                        ),

                        SizedBox(width: 17.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text:
                                      "${warentyRequestProvider.selectedWarranty?.user?.name ?? ""}",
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
                                      "${warentyRequestProvider.selectedWarranty?.user?.email ?? ""}",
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
                                  int? batteryId = warentyRequestProvider
                                      .selectedWarranty?.id;
                                  ;
                                  if (batteryId != null) {
                                    await warentyRequestProvider
                                        .warrantyRequstAccept(batteryId);

                                    // Show Success Alert Dialog
                                    if (context.mounted) {
                                      // Ensures context is valid
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Row(
                                              children: [
                                                Icon(
                                                    Icons.warning_amber_rounded,
                                                    color: Colors.red),
                                                SizedBox(width: 8),
                                                Text("Confirm Approve"),
                                              ],
                                            ),
                                            content: Text(
                                                "Warranty approved successfully."),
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
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 12,
                                      horizontal: 20), // Adjusted padding
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(99),
                                    color: Color(0xffECFAF2),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/icons/check.png",
                                        color: Color(0xff00B96B),
                                        height: 12,
                                        width: 12,
                                      ),
                                      SizedBox(width: 8),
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
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  //debugPrint("\n\n warrenty request Id ${"${warentyRequestProvider.selectedWarranty?.battery?.name ?? ""}",}");
                                  int? warrantyId = warentyRequestProvider
                                      .selectedWarranty?.id;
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
