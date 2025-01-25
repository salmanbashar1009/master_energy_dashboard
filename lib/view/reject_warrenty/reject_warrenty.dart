import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RejectWarrenty extends StatelessWidget {
  const RejectWarrenty({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      contentPadding: EdgeInsets.only(top: 50, left: 32, right: 32, bottom: 32),
      content: Container(
        width: 500.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/logout.png",
              height: 100,
            ),
            SizedBox(
              height: 20.h,
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Reject Warranty Request",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 24.sp,
                      color: Color(0xff1D1F2C),
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            SizedBox(
              height: 16.h,
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                "This action will permanently deny the request and",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 16.sp,
                      color: Color(0xff1D1F2C),
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                "prevent further processing. Please confirm your decision.",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 16.sp,
                      color: Color(0xff1D1F2C),
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 56.h,
                  width: 210.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFF6F8FA),
                  ),
                  child: MaterialButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "cancel",
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontSize: 16.sp,
                                color: Color(0xff1D1F2C),
                                fontWeight: FontWeight.w500,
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
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xffEB3D4D),
                  ),
                  child: MaterialButton(
                    onPressed: () {},
                    child: Text(
                      "Reject",
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontSize: 16.sp,
                                color: Color(0xFFFFFFFF),
                                fontWeight: FontWeight.w500,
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
  }
}
