import 'package:battary_warranty_dashboard/Utils/tile_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFECEFF3),
      child: Padding(
        padding: EdgeInsets.all(40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Notifications"),
            SizedBox(
              height: 18.h,
            ),

            Container(
              width: double.infinity,
              height: 482.h,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20.r)
              ),
              child: Padding(
                padding:  EdgeInsets.all(48.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with Logo and Title
                    Row(
                      children: [
                        // Logo Container
                        Container(
                          width: 100,
                          height: 100,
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
                          child: Stack(
                            children: [
                              Center(
                                child: Image.asset(
                                  'assets/images/user1.png',
                                  width: 100,
                                  height: 100,// Add your logo asset
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Positioned(
                                right: 4,
                                bottom: 4,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: Colors.black,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Title and Subtitle
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  [
                            Text(
                              'Master Energy',
                              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 22.sp,
                                color: Color((0xFF1D1F2C))
                              )
                            ),
                            Text(
                              'Admin',
                              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Color((0xFF9A9A9A))
                              ))
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 48),
                    TextFormField(
                      cursorHeight: 32.h,
                      decoration: InputDecoration(
                        labelText: "Name",
                        hintText: "",
                        labelStyle:TextStyle(color: Color(0xFF777E90),fontSize: 10.sp,fontWeight: FontWeight.w400),
                        floatingLabelAlignment: FloatingLabelAlignment.start,
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF777E90))
                        ),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFF777E90))
                          ),
                        suffixIcon: Container(
                          width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Color(0xFFECFAF2),
                              borderRadius: BorderRadius.circular(8.r)
                            ),
                            child: Icon(Icons.done_outline,color: Color(0xFF067647),size: 16,))
                      ),
                    )

                  ],
                ),
              ),
              ),
          ],
        ),
      ),
    );
  }
}



