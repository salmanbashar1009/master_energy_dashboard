// ignore_for_file: sort_child_properties_last

import 'package:battary_warranty_dashboard/Utils/animatedProgressBAr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Warrantyclaim extends StatelessWidget {
  final String battaryImg;
  final String title;
  final String srlNum;
  final String date;
  final String dateLefts;
  final double warrenty_starts;

  const Warrantyclaim(
      {super.key,
      required this.battaryImg,
      required this.title,
      required this.srlNum,
      required this.date,
      required this.dateLefts,
      required this.warrenty_starts});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 1024.w,
        height: 628.h,
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                margin: EdgeInsets.only(top: 18, left: 18),
                child: Image.asset(battaryImg
                    // "assets/images/battery.png",
                    ),
              ),
            ),
            SizedBox(width: 24.w),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffFFFFFF),
                ),
                padding: EdgeInsets.only(top: 18, right: 18),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        title,
                        // "Motorcycle Battery 12v-4L",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff1D1F2C),
                            ),
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    Row(
                      children: [
                        Text(
                          "Serial Number: ",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff1D1F2C),
                                  ),
                        ),
                        Text(
                          srlNum,
                          // "2A-b6K2-58",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff070707),
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    Row(
                      children: [
                        Text(
                          "Issue Date: ",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff1D1F2C),
                                  ),
                        ),
                        Text(
                          date,
                          // "19 december 2024",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff070707),
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 36.h,
                    ),
                    Divider(
                      color: Color(0xffECEFF3),
                      thickness: 1,
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Remaining Warranty (12 month warranty)",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff070707),
                            ),
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        dateLefts,
                        // "1 months 6 days",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffE11E1B),
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    //------------------------------------------------------------
                    //progressBar
                    AnimatedProgressBar(
                      barWidth: 484,
                      completedValue: warrenty_starts,
                      totalValue: 100,
                    ),
                    //------------------------------------------------------------
                    SizedBox(
                      height: 24.h,
                    ),
                    Divider(
                      color: Color(0xffECEFF3),
                      thickness: 1,
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Update Warranty Status",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff070707),
                                  ),
                        )),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      children: [
                        //aprove button
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 56.h,
                            width: 224.w,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(99),
                                color: Color(0XFFECFAF2),
                                border: Border.all(color: Color(0xffABEFC6))),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.done,
                                  color: Color(0xff00B96B),
                                  size: 16,
                                ),
                                Text(
                                  "Approve",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff00B96B),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 16.w,
                        ),

                        //reject button
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 56.h,
                            width: 224.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color: Color(0xFFFE6461).withOpacity(0.07),
                              border: Border.all(
                                color: Color(
                                  0xFFFF0000,
                                ).withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.close,
                                  color: Color(0xffFF00001),
                                  size: 16,
                                ),
                                Text(
                                  "Reject",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xffFF0000),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
