import 'package:battary_warranty_dashboard/model/battery_model.dart';
import 'package:battary_warranty_dashboard/view/dashboard/widget/user_count_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_models/all_warranty_provider.dart';
import '../../view_models/user_profile_provider.dart';

import 'dashboard_battarydata_screen.dart';
import 'dashboard_userdata_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();
    final userProfileProvider = context.watch<UserProfileProvider>();

    return Scaffold(
      backgroundColor: Color(0xffF4F4F4),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [


              // Expanded(
              //   child: ListView.builder(
              //     itemCount: allWarrantyProvider.batteryModel.batteries?.length ?? 0,
              //     itemBuilder: (context, index) {
              //       final battery = allWarrantyProvider.batteryModel.batteries![index];
              //       return ListTile(
              //         leading: battery.image != null
              //             ? Image.network(battery.image!)
              //             : Icon(Icons.battery_full),
              //         title: Text(battery.name ?? 'No Name'),
              //         subtitle: Text('Serial: ${battery.serialNumber ?? 'Unknown'}'),
              //         trailing: Text('Status: ${battery.status ?? 'Unknown'}'),
              //       );
              //     },
              //   ),
              // ),

              SizedBox(
                height: 20.h,
              ),
              UserCountWidget(),
              SizedBox(
                height: 20,
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: Text("User Management",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 20,
                          color: Color(0xff070707),
                          fontWeight: FontWeight.w800))),
              SizedBox(
                height: 18.h,
              ),
              Container(
                width: double.infinity,
                height: 250,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: DashboardUserdataScreen(),
              ),
              SizedBox(
                height: 32.h,
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: Text("Warranty Management",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 20,
                          color: Color(0xff070707),
                          fontWeight: FontWeight.w800))),
              SizedBox(
                height: 18.h,
              ),
              Container(
                width: double.infinity,
                height: 250,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: DashboardBattarydataScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
