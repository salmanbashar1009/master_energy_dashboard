import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/user_info_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        'Product Name': 'Motorcycle Battery 12v-4L',
        'Serial Number': 'ME 875698',
        'Issue Date': '2024-01-15',
        'Warranty Left': '9 month 12 days',
        'Status': 'Active',
      },
      {
        'Product Name': 'Motorcycle Battery 12v-6.5L',
        'Serial Number': 'ME 875698',
        'Issue Date': '2023-05-19',
        'Warranty Left': '9 month 12 days',
        'Status': 'Active',
      },
      {
        'Product Name': 'Motorcycle Battery 12v-6.5L',
        'Serial Number': 'ME 875698',
        'Issue Date': '2021-06-15',
        'Warranty Left': '0 month 00 days',
        'Status': 'Expire',
      },
      {
        'Product Name': 'Motorcycle Battery 12v-6.5L',
        'Serial Number': 'ME 875698',
        'Issue Date': '2021-06-15',
        'Warranty Left': '0 month 00 days',
        'Status': 'Expire',
      },
    ];

    return Container(
      color: Color(0xFFECEFF3),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: Color(0xFF1D1F2C),
                      size: 24,
                    ),
                  ),
                  RichText(
                      text: TextSpan(children: [
                    TextSpan(
                      text: "Warranty Management ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xffA5A5AB),
                          ),
                    ),
                    TextSpan(
                        text: "/ Warranty Details",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: Color(0xff1D1F2C),
                            ))
                  ])),
                ],
              ),

              Text(
                "User Details",
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: Color(0xFF1D1F2C), fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 16,
              ),
              UserInfoTile(),
              SizedBox(
                height: 32,
              ),

              // User's all battery list table
              Text(
                "All batteries",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(fontSize: 18, color: Color(0xFF1D1F2C)),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                width: double.infinity,
                height: 344,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: Column(children: [
                  // First row with border radius
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: BodyHeader(),
                  ),
                  // Scrollable content
                  ProductInfo(products: products)
                ]),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                width: double.infinity,
                height: 216,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: Column(children: [
                  // First row with border radius
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: BodyHeader(),
                  ),
                  // Scrollable content
                  ProductInfo(products: products)
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}






