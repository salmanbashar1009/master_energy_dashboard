import 'package:battary_warranty_dashboard/Utils/tile_card.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:battary_warranty_dashboard/view_models/user_profile_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileProvider = context.watch<UserProfileProvider>();
    final totalPages = userProfileProvider.totalPages;
    final totalItems = userProfileProvider.totalItems;
    final currentPage = userProfileProvider.currentPage;
    final paginatedData = userProfileProvider.paginatedData;

    return Container(
      color: Color(0xFFECEFF3),
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {

                  },
                  icon: Icon(
                    Icons.arrow_back_ios, color: Color(0xFF1D1F2C), size: 24,),
                ),
                RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: "Warranty Management ",
                        style: Theme
                            .of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                          fontSize: 14,
                          color: Color(0xffA5A5AB),
                        ),
                      ),
                      TextSpan(
                          text: "/ Warranty Details",
                          style: Theme
                              .of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                            fontSize: 14,
                            color: Color(0xff1D1F2C),
                          ))
                    ])),
              ],
            ),
            SizedBox(height: 40,),

            Text("User Details", style: Theme
                .of(context)
                .textTheme
                .headlineMedium!
                .copyWith(
                color: Color(0xFF1D1F2C),
                fontWeight: FontWeight.w500
            ),),
            SizedBox(
              height: 16,
            ),
            Container(
              width: double.infinity,
              height: 120,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(12)
              ),
              child: Row(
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
                        'Robert Fox',
                        style: Theme
                            .of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(
                            color: Color((0xFF1D1F2C))
                        ),
                      ),
                      SizedBox(height: 12,),
                      RichText(
                          text: TextSpan(children: [
                            TextSpan(
                              text: "E-mail: ",
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                color: Color(0xFF070707),
                              ),
                            ),
                            TextSpan(
                                text: "robert@example.com",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                  color: Color(0xFF4A4C56),
                                ))
                          ])),
                      SizedBox(height: 12),
                      RichText(
                          text: TextSpan(children: [
                            TextSpan(
                              text: "Joined: ",
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                color: Color(0xFF070707),
                              ),
                            ),
                            TextSpan(
                                text: " 10 December 2020",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                  color: Color(0xFF4A4C56),
                                ))
                          ])),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 32,),
            Text("All batteries", style: Theme
                .of(context)
                .textTheme
                .headlineMedium!
                .copyWith(
                fontSize: 18,
                color: Color(0xFF1D1F2C)
            ),),
            SizedBox(height: 16,),
            Container(
              width: double.infinity,
              height: 344,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20)
              ),

              child: Column(
                children: [
                  BodyHeader(text1: "Product Name",
                      widget: Text("Action"),
                      text2: "Serial Number",
                      text3: "Issue Date",
                      text4: "Warranty Left"),

                  // Paginated User Data
                  Expanded(
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return ProductInfo(text1: "Motorcycle Battery 12v-4L",
                            text2: "ME 875698",
                            text3: "2024-01-15",
                            text4: "9 month 12 days",
                            icon1: Icons.visibility_outlined,
                            iconColor1: Color(0xFF4A4C56),
                            icon2: Icons.delete_forever_outlined,
                            iconColor2: Color(0xFFEB3D4D));
                      },
                    ),
                  )
                ],
              ),

            ),
          ],
        ),
      ),
    );
  }
}

class buildTextField extends StatelessWidget {
  buildTextField({
    super.key, required this.label, required this.icon, required this.iconColor, this.iconBoxColor,
  });

  // final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color iconColor;
  final iconBoxColor;

  @override
  Widget build(BuildContext context) {
    return TextFormField(

      cursorHeight: 32,
      decoration: InputDecoration(
          labelText: label,
          hintText: "",
          labelStyle: TextStyle(color: Color(0xFF777E90),
              fontSize: 12,
              fontWeight: FontWeight.w400),
          floatingLabelAlignment: FloatingLabelAlignment.start,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))
          ),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF777E90))
          ),
          suffixIcon: Container(
              width: 26,
              height: 26,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: iconBoxColor,
                  borderRadius: BorderRadius.circular(8.r)
              ),
              child: Icon(icon, color: iconColor, size: 16,))
      ),
    );
  }
}



