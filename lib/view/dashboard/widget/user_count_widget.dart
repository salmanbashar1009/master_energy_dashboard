import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../view_models/all_warranty_provider.dart';
import '../../../view_models/user_mangment_provider.dart';
import '../../../view_models/warrant_provider_tab_one.dart';

class UserCountWidget extends StatelessWidget {
  const UserCountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final userManagementProvider = context.watch<UserManagementProvider>();

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.only(
                left: 24.w, top: 24.h, right: 30.w, bottom: 24.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  "${userManagementProvider.allUsersModel.statistics?.totalBatteries}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32,
                        color: Color(0xff1F1F1F),
                      ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/inactive.png',
                      width: 20.r,
                      height: 20.r,
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(
                      
                        "Total Batteries",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F),
                            ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 32.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(
                left: 24.w, top: 24.h, right: 30.w, bottom: 24.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  "${userManagementProvider.allUsersModel.statistics?.activeBatteries}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32,
                        color: Color(0xff1F1F1F),
                      ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/active.png',
                      width: 20.r,
                      height: 20.r,
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(

                        "Active Batteries",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F),
                            ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 32.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(
                left: 24.w, top: 24.h, right: 30.w, bottom: 24.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  "${userManagementProvider.allUsersModel.statistics?.activeUsers}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32,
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
                    Flexible(
                      child: Text(
                        "Active User",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1F1F1F),
                            ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        softWrap: true,
                      ),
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
