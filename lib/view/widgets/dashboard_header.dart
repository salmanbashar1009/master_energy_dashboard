import 'package:battary_warranty_dashboard/view/widgets/custom_notification_icon.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
            width: 250,
            height: 48,
            padding: EdgeInsets.only(left: 16, top: 8, right: 8, bottom: 8),
            decoration: BoxDecoration(
                border: Border.all(color: Color(0xFFDFE1E7)),
                borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/search.png",
                  width: 18,
                  height: 18,
                  fit: BoxFit.contain,
                ),
                Expanded(
                  child: TextFormField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10),
                        hintText: "Search anything…",
                        hintStyle: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                      )),
                ),
              ],
            )),
        SizedBox(
          width: 20,
        ),
        CustomNotificationIcon(),
        SizedBox(
          width: 16,
        ),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
              shape: BoxShape.circle, border: Border.all(color: Colors.grey)),
          child: Icon(
            Icons.person,
            size: 18,
          ),
        ),
      ],
    );
  }
}
