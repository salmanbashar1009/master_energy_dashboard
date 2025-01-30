import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/registration_request_provider.dart';

class RegistrationRequestDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  const RegistrationRequestDetailScreen({super.key, this.battary});

  @override
  Widget build(BuildContext context) {
    final registrationRequestProvider =
        context.watch<RegistrationRequestProvider>();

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
                      "${registrationRequestProvider.battery?.name}",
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
                                "${registrationRequestProvider.battery?.serialNumber}",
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
                            text: 'Status : ',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff4A4C56),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                                "${registrationRequestProvider.battery?.status}",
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
                                "${registrationRequestProvider.battery?.purchaseDate}",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff070707),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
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
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text:
                                      "${registrationRequestProvider.battery?.user?.name}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 16.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )),
                              TextSpan(
                                  text: "(user) ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w400,
                                      ))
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
                                  text:  "${registrationRequestProvider.battery?.user?.email}",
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
                      height: 20,
                    ),
                    // allWarrantyProvider.singleBattery['Status'] =="Expired"
                    //     ?
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Do you want to confirm the registration?",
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
                            GestureDetector(
                              onTap: () async {


                                int? batteryId = registrationRequestProvider.battery?.id;
                                if (batteryId != null) {
                                  await registrationRequestProvider.requestAccept(batteryId);

                                  // Show Success Alert Dialog
                                  if (context.mounted) { // Ensures context is valid
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: Row(
                                            children: [
                                              Icon(Icons.warning_amber_rounded, color: Colors.red),
                                              SizedBox(width: 8),
                                              Text("Confirm Approve"),
                                            ],
                                          ),
                                          content: Text("registration approved successfully."),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop(true); // Confirm rejection
                                                Provider.of<DashboardMenuProvider>(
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
                                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(99),
                                  color: Color(0xffECFAF2),

                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.check, color: Color(0xff00B96B)),
                                    SizedBox(width: 8),
                                    Text(
                                      "Approve",
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: Color(0xff067647),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),

                              ),
                            ),

                            SizedBox(
                              width: 10,
                            ),
      GestureDetector(
        onTap: () async {
          int? batteryId = registrationRequestProvider.battery?.id;
          if (batteryId != null) {
            // Show Confirmation Dialog before rejecting
            bool confirmReject = await showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.red),
                      SizedBox(width: 8),
                      Text("Confirm Rejection"),
                    ],
                  ),
                  content: Text("Are you sure you want to reject this request?"),
                  actions: [
                    TextButton(
                      onPressed: () {

                        Navigator.of(context).pop(true); // Confirm rejection
                        Provider.of<DashboardMenuProvider>(
                          context,
                          listen: false,

                        ).setSelectedIndex(2);

                      },
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(true); // Confirm rejection

                        Provider.of<DashboardMenuProvider>(
                          context,
                          listen: false,

                        ).setSelectedIndex(2);

                      },
                      child: Text("Reject", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                );
              },
            );

            // If user confirms, proceed with rejection
            if (confirmReject == true) {
              await registrationRequestProvider.requestRejected(batteryId);

              // Show Success Alert Dialog after rejection
              if (context.mounted) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(

                      title: Row(
                        children: [
                          Icon(Icons.cancel, color: Colors.red),
                          SizedBox(width: 8),
                          Text("Request Rejected"),
                        ],
                      ),
                      content: Text("registration request has been rejected successfully."),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close dialog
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
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 60),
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
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Color(0xffFF6161),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 2,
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
