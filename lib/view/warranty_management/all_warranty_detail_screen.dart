import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/warrant_provider_tab_one.dart';

class AllWarrantyDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? battary;

  const AllWarrantyDetailScreen({super.key, this.battary});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<WarrantProviderTabOne>();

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
                  ?.copyWith(color: Color(0xff1D1F2C), fontSize: 24),
            ),
          ),
          SizedBox(
            height: 16.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                userProfileProvider.warranty!.image ?? "",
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

              SizedBox(width: 22.w,),

              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userProfileProvider.warranty?.batteryName ?? "",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 20,
                            color: Color(0xff070707),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    SizedBox(height: 16.h),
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
                                "${userProfileProvider.warranty?.serialNumber}",
                            style: TextStyle(
                              fontSize: 14,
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
                            text: 'Issue date: ',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xff4A4C56),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text:
                                "${userProfileProvider.warranty?.requestDate}",
                            style: TextStyle(
                              fontSize: 14,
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
                        fontSize: 14,
                        color: Color(0xff070707),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "${userProfileProvider.warranty?.requestDate}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xff070707),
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
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text:   "${userProfileProvider.warranty?.user!.name!}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        color: Color(0xff070707),
                                        fontWeight: FontWeight.w400,
                                      )),
                              TextSpan(
                                  text: "(user) ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 14,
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
                                        fontSize: 16,
                                        color: Color(0xff1D1F2C),
                                        fontWeight: FontWeight.w500,
                                      )),
                              TextSpan(
                                  text:   "${userProfileProvider.warranty!.user!.email}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        color: Color(0xff070707),
                                        fontWeight: FontWeight.w400,
                                      ))
                            ])),
                          ],
                        )
                      ],
                    ),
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
