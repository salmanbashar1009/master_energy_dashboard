import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/user_profile_provider.dart';

class UserProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();

    return Scaffold(
        body: Column(
      children: [
        SizedBox(height: 20,),
        Align(
            alignment: Alignment.bottomLeft,
            child: Text("User Management")),
        Transform.translate(
          offset: Offset(-1, 0),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 16.h,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: const Color(0xffE9E9EA),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Expanded(
                      child: Text(
                    "User Name",
                    textAlign: TextAlign.center,
                  )),
                  Expanded(
                      child: Text(
                    "E-Mail",
                    textAlign: TextAlign.center,
                  )),
                  Expanded(
                      child: Text(
                    "Active Batteries",
                    textAlign: TextAlign.center,
                  )),
                  Expanded(
                      child: Text(
                    "Warranty Left",
                    textAlign: TextAlign.center,
                  )),
                  Expanded(
                      child: Text(
                    "Action",
                    textAlign: TextAlign.center,
                  )),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: userProfileProvider.userData.length,
              itemBuilder: (context, index) {
                final user = userProfileProvider.userData[index];
                final batteries = user['battary'] as List;
                final activeBatteries =
                    batteries.where((b) => b['Status'] == 'Active').length;
                final inactiveBatteries =
                    batteries.where((b) => b['Status'] != 'Active').length;
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1.w,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Transform.translate(
                            offset: Offset(-23, 0),
                            child: Text(
                              '${user["name"]}',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        Expanded(
                            child: Text(
                          ' ${user["email"]}',
                          textAlign: TextAlign.left,
                        )),
                        Expanded(
                          child: Text(
                            '$activeBatteries',
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Expanded(
                          child: Transform.translate(
                            offset: Offset(-27, 0),
                            child: Text(
                              '$inactiveBatteries',
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // allWarrantyProvider.toggleDetailsShow();
                            // allWarrantyProvider.setBattery(index);
                          },
                          child: Transform.translate(
                            offset: Offset(-110, 0),
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: const Color(0xffE9E9EA),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Icon(Icons.remove_red_eye, size: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
        )
      ],
    )

        // ListView.builder(
        //   itemCount: userData.length,
        //   itemBuilder: (context, index) {
        //     final user = userData[index];
        //
        //     // Calculate active and inactive battery counts
        //     final batteries = user['battary'] as List;
        //     final activeBatteries = batteries.where((b) => b['Status'] == 'Active').length;
        //     final inactiveBatteries = batteries.where((b) => b['Status'] != 'Active').length;
        //
        //     return Card(
        //       margin: EdgeInsets.all(8.0),
        //       child: Padding(
        //         padding: const EdgeInsets.all(16.0),
        //         child: Column(
        //           children: [
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //               children: [
        //                 Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     Text(
        //                       'Name: ${user["name"]}',
        //                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        //                     ),
        //                     Text('Email: ${user["email"]}'),
        //                   ],
        //                 ),
        //                 Icon(
        //                   Icons.account_circle,
        //                   size: 40,
        //                   color: Colors.blueAccent,
        //                 ),
        //               ],
        //             ),
        //             SizedBox(height: 16),
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //               children: [
        //                 Column(
        //                   children: [
        //                     Text(
        //                       'Active Batteries',
        //                       style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
        //                     ),
        //                     Text(
        //                       '$activeBatteries',
        //                       style: TextStyle(fontSize: 16, color: Colors.green),
        //                     ),
        //                   ],
        //                 ),
        //                 Column(
        //                   children: [
        //                     Text(
        //                       'Inactive Batteries',
        //                       style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
        //                     ),
        //                     Text(
        //                       '$inactiveBatteries',
        //                       style: TextStyle(fontSize: 16, color: Colors.red),
        //                     ),
        //                   ],
        //                 ),
        //               ],
        //             ),
        //           ],
        //         ),
        //       ),
        //     );
        //   },
        // ),
        );
  }
}
