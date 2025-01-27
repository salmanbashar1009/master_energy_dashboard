import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../view_models/user_profile_provider.dart';

class UserInfoTile extends StatelessWidget {
  const UserInfoTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();
    return Container(
      width: double.infinity,
      height: 120,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo Container
          Container(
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
              child: Image.asset(
                'assets/images/user1.png',
                width: 72,
                height: 72, // Add your logo asset
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Title and Subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${userProfileProvider.singleUserData[0]['name']}',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge!
                    .copyWith(
                    color: Color((0xFF1D1F2C),)),
              ),
              SizedBox(
                height: 12,
              ),
              RichText(
                  text: TextSpan(children: [
                TextSpan(
                  text: "E-mail: ",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xFF070707),
                      ),
                ),
                TextSpan(
                    text: '${userProfileProvider.singleUserData[0]['email']}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xFF4A4C56),
                        ))
              ])),
              SizedBox(height: 12),
              RichText(
                  text: TextSpan(children: [
                TextSpan(
                  text: "Joined: ",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xFF070707),
                      ),
                ),
                TextSpan(
                    text: " 10 December 2020",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xFF4A4C56),
                        ))
              ])),
            ],
          ),
          Spacer(),

          GestureDetector(
            onTap: () {},
            child: Container(
                padding: EdgeInsets.all(6),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    color: Color(0xFFF6F8FA),
                    borderRadius: BorderRadius.circular(8)),
                child: Image.asset(
                  "assets/images/delete.png",
                  fit: BoxFit.contain,
                  width: 16,
                  height: 16,
                )),
          ),
        ],
      ),
    );
  }
}
