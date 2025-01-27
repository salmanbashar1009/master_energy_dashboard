import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../view_models/all_warranty_provider.dart';
import '../../../view_models/user_profile_provider.dart';

class UserCountWidget extends StatelessWidget {
  const UserCountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final userProfileProvider = context.watch<UserProfileProvider>();

    return Row(
      children: [
        // Expanded(
        //   child: Container(
        //     padding: EdgeInsets.only(
        //         left: 24.sp, top: 24.sp, right: 30.sp, bottom: 24.sp),
        //     decoration: BoxDecoration(
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(12.r),
        //     ),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Text(
        //           "${allWarrantyProvider.batteryData.length}",
        //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
        //                 fontSize: 32.sp,
        //                 color: Color(0xff1F1F1F),
        //               ),
        //         ),
        //         SizedBox(height: 8.h),
        //         Row(
        //           children: [
        //             Image.asset(
        //               'assets/images/inactive.png',
        //               width: 20.r,
        //               height: 20.r,
        //             ),
        //             SizedBox(width: 8.w),
        //             Text(
        //               "Total Batteries",
        //               style: Theme.of(context).textTheme.bodySmall?.copyWith(
        //                     fontSize: 14.sp,
        //                     color: Color(0xff1F1F1F),
        //                   ),
        //               overflow: TextOverflow.ellipsis,
        //               maxLines: 2,
        //               softWrap: true,
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        SizedBox(width: 32.w),
        // Expanded(
        //   child: Container(
        //     padding: EdgeInsets.only(
        //         left: 24.sp, top: 24.sp, right: 30.sp, bottom: 24.sp),
        //     decoration: BoxDecoration(
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(12.r),
        //     ),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Text(
        //           "${allWarrantyProvider.allActiveBatteries}",
        //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
        //                 fontSize: 32.sp,
        //                 color: Color(0xff1F1F1F),
        //               ),
        //         ),
        //         SizedBox(height: 8.h),
        //         Row(
        //           children: [
        //             Image.asset(
        //               'assets/images/active.png',
        //               width: 20.r,
        //               height: 20.r,
        //             ),
        //             SizedBox(width: 8.w),
        //             Text(
        //               "Active Batteries",
        //               style: Theme.of(context).textTheme.bodySmall?.copyWith(
        //                     fontSize: 14.sp,
        //                     color: Color(0xff1F1F1F),
        //                   ),
        //               overflow: TextOverflow.ellipsis,
        //               maxLines: 2,
        //               softWrap: true,
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        SizedBox(width: 32.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(
                left: 24.sp, top: 24.sp, right: 30.sp, bottom: 24.sp),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${userProfileProvider.totalUser}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32.sp,
                        color: Color(0xff1F1F1F),
                      ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/profile.png',
                      width: 20.r,
                      height: 20.r,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "Active User",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Color(0xff1F1F1F),
                          ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      softWrap: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
