import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../view_models/dashboard_menu_provider.dart';
import '../../view_models/registration_request_provider.dart';

class RegistrationRequestDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  RegistrationRequestDetailScreen({super.key, this.battary});
  @override
  Widget build(BuildContext context) {
    final registrationRequestProvider =
        context.watch<RegistrationRequestProvider>();

    return Container(
      child: Padding(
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

              ),
            ],
          ),
          SizedBox(height: 38,),


          Align(
            alignment: Alignment.topLeft,

            child: Text("Registration Details",style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Color(0xff1D1F2C),
                fontSize: 24.sp
            ),),
          ),
          SizedBox(height: 16,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Image(
                  image: registrationRequestProvider.battery?.image != null &&
                      registrationRequestProvider.battery!.image!.startsWith('http')
                      ? NetworkImage(registrationRequestProvider.battery!.image!)
                      : AssetImage(registrationRequestProvider.battery?.image ?? "assets/images/default.png") as ImageProvider,
                  errorBuilder: (context, error, stackTrace) {
                    debugPrint("Error loading image: ${registrationRequestProvider.battery?.image}");
                    return Image.asset("assets/images/default.png"); // Fallback image
                  },
                  fit: BoxFit.cover,
                  height: 270,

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
                          color: Color(
                              0xff1D1F2C), // Red color for the second part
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
                    ?.copyWith(color: Color(0xff1D1F2C), fontSize: 24),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              child: Row(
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
                    width: 24.w,
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${registrationRequestProvider.battery?.name}",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 24,
                                  color: Color(0xff1D1F2C),
                                  fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 14.h),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Serial Number: ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff4A4C56),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text:
                                    "${registrationRequestProvider.battery?.serialNumber}",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff070707),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12.h),
                        // RichText(
                        //   text: TextSpan(
                        //     children: [
                        //       TextSpan(
                        //         text: 'Status : ',
                        //         style: TextStyle(
                        //           fontSize: 14,
                        //           color: Color(0xff4A4C56),
                        //           fontWeight: FontWeight.w400,
                        //         ),
                        //       ),
                        //       TextSpan(
                        //         text:
                        //             "${registrationRequestProvider.battery?.status}",
                        //         style: TextStyle(
                        //           fontSize: 14,
                        //           color: Color(0xff070707),
                        //           fontWeight: FontWeight.w400,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        SizedBox(height: 12.h),

                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Purchase Date: ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff4A4C56),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: DateFormat('yyyy-MM-dd').format(
                                  registrationRequestProvider
                                          .battery?.purchaseDate is DateTime
                                      ? registrationRequestProvider
                                          .battery?.purchaseDate as DateTime
                                      : DateTime.now(),
                                ),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff070707),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 36,
                        ),
                        Divider(
                          color: Color(0xffECEFF3),
                        ),
                        SizedBox(height: 24.h),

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
                                            fontSize: 16,
                                            color: Color(0xff1D1F2C),
                                            fontWeight: FontWeight.w500,
                                          )),
                                ])),

                                SizedBox(
                                  height: 12,
                                ),
                                RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: "E-mail: ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontSize: 14,
                                            color: Color(0xff070707),
                                            fontWeight: FontWeight.w500,
                                          )),
                                  TextSpan(
                                      text:
                                          "${registrationRequestProvider.battery?.user?.email}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontSize: 14,
                                            color: Color(0xff4A4C56),
                                            fontWeight: FontWeight.w400,
                                          ))
                                ])),

                                // Text("${allWarrantyProvider.singleBattery['Status']} months remaining")
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 24,
                        ),
                        Divider(
                          color: Color(0xffECEFF3),
                        ),
                        SizedBox(
                          height: 14,
                        ),
                        // allWarrantyProvider.singleBattery['Status'] =="Expired"
                        //     ?
                        Text("Select Remaining Warranty"),
                        SizedBox(
                          height: 20,
                        ),
                        TextField(
                          controller:
                              registrationRequestProvider.datecontroller,
                          decoration: InputDecoration(
                              filled: true,
                              fillColor: Color(0xFFFFFFFF),
                              suffixIcon: Icon(
                                Icons.calendar_month_outlined,
                                size: 16,
                              ),
                              enabledBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xFFD0D5DD)),
                                  borderRadius: BorderRadius.circular(8)),
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xFFD0D5DD)))),
                          readOnly: true,
                          onTap: () {
                            registrationRequestProvider.selectDatePick(context);
                            ///////
                            ///
                            ///
                            ///
                            ///
                            ///
                            ///
                            ///
                            ///
                            ///
                            ///
                          },
                        ),
                        SizedBox(
                          height: 24,
                        ),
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
                                // Approve Button
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () async {
                                      int? batteryId =
                                          registrationRequestProvider
                                              .battery?.id;
                                      if (batteryId != null) {
                                        await registrationRequestProvider
                                            .requestAccept(batteryId);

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
                                                        Icons
                                                            .warning_amber_rounded,
                                                        color: Colors.red),
                                                    SizedBox(width: 8),
                                                    Text("Confirm Approve"),
                                                  ],
                                                ),
                                                content: Text(
                                                    "Registration approved successfully."),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10), // Spacing between buttons
                                // Reject Button
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () async {
                                      int? batteryId =
                                          registrationRequestProvider
                                              .battery?.id;
                                      if (batteryId != null) {
                                        // Show Confirmation Dialog before rejecting
                                        bool confirmReject = await showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Row(
                                                children: [
                                                  Icon(
                                                      Icons
                                                          .warning_amber_rounded,
                                                      color: Colors.red),
                                                  SizedBox(width: 8),
                                                  Text("Confirm Rejection"),
                                                ],
                                              ),
                                              content: Text(
                                                  "Are you sure you want to reject this request?"),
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
                                          await registrationRequestProvider
                                              .requestRejected(batteryId);

                                          // Show Success Alert Dialog after rejection
                                          if (context.mounted) {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  backgroundColor:
                                                      Color(0xFFFFFFFF),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  contentPadding:
                                                      EdgeInsets.only(
                                                          top: 50,
                                                          left: 32,
                                                          right: 32,
                                                          bottom: 32),
                                                  content: Container(
                                                    width: 500.w,
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Image.asset(
                                                          "assets/icons/logout.png",
                                                          height: 100,
                                                        ),
                                                        SizedBox(
                                                          height: 20.h,
                                                        ),
                                                        Align(
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            "Reject Warranty Request",
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium
                                                                ?.copyWith(
                                                                  fontSize: 24,
                                                                  color: Color(
                                                                      0xff1D1F2C),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 16.h,
                                                        ),
                                                        Align(
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            "This action will permanently deny the request and",
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium
                                                                ?.copyWith(
                                                                  fontSize: 16,
                                                                  color: Color(
                                                                      0xff1D1F2C),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                ),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            "prevent further processing. Please confirm your decision.",
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium
                                                                ?.copyWith(
                                                                  fontSize: 16,
                                                                  color: Color(
                                                                      0xff1D1F2C),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 20.h,
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              height: 56.h,
                                                              width: 210.w,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color: Color(
                                                                    0xFFF6F8FA),
                                                              ),
                                                              child:
                                                                  MaterialButton(
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                                child: Text(
                                                                  "cancel",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .displayMedium
                                                                      ?.copyWith(
                                                                        fontSize:
                                                                            16,
                                                                        color: Color(
                                                                            0xff1D1F2C),
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: 16.w,
                                                            ),
                                                            Container(
                                                              height: 56.h,
                                                              width: 210.w,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color: Color(
                                                                    0xffEB3D4D),
                                                              ),
                                                              child:
                                                                  MaterialButton(
                                                                onPressed:
                                                                    () {},
                                                                child: Text(
                                                                  "Reject",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .displayMedium
                                                                      ?.copyWith(
                                                                        fontSize:
                                                                            16,
                                                                        color: Color(
                                                                            0xFFFFFFFF),
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          }
                                        }
                                      }
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 20), // Adjusted padding
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(99),
                                        color: Color(0xffFFEDED),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                            maxLines: 2,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
