import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../view_models/user_mangment_provider.dart';
import '../../../view_models/usert_detail_provider.dart';

class UserInfoTile extends StatelessWidget {
  const UserInfoTile({super.key});

  @override
  Widget build(BuildContext context) {

    final userManagementProvider = context.watch<UsertDetailProvider>();

    debugPrint("\n\nUser name : ${userManagementProvider.singleUserData.data?.user?.name ?? "N/A"}");

    //  Ensure user data exists before accessing [0]
  //  final hasUserData = userManagementProvider.singleUserData != null;
    //final userData = hasUserData ? userManagementProvider.singleUserData;

    return Container(
      width: double.infinity,
      height: 120,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo Container
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Image.network(
                  userManagementProvider.singleUserData.data?.user?.image ?? "",
                  width: 50,
                  height: 50,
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
              ),
            ),
          ),
          SizedBox(width: 16.w),

          // Title and Subtitle
          Expanded(
            flex: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userManagementProvider.singleUserData.data?.user?.name ?? "Unknown User", //  Handle null values
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: const Color(0xFF1D1F2C),
                  ),
                ),
                SizedBox(height: 12.h),
                RichText(
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "E-mail: ",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF070707),
                        ),
                      ),
                      TextSpan(
                        text: userManagementProvider.singleUserData.data?.user?.email ?? "N/A", //  Handle missing email
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                RichText(
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Joined: ",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF070707),
                        ),
                      ),
                      TextSpan(
                        text: " 10 December 2020",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ),

          const Spacer(),

          // Delete Action
          GestureDetector(
            onTap: () {
              debugPrint("Delete action tapped");
            },
            child: Container(
              padding: const EdgeInsets.all(6),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                "assets/images/delete.png",
                fit: BoxFit.contain,
                width: 16,
                height: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
