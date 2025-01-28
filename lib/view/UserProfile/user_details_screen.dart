import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/user_info_tile.dart';
import 'package:provider/provider.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController controller1 = ScrollController();
    final ScrollController controller2 = ScrollController();

    // This list is a demo data. Remove it when API is implemented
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
      padding: EdgeInsets.all(40),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Provider.of<DashboardMenuProvider>(context, listen: false)
                        .toggleIsUserDetailScreen(false);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: Color(0xFF1D1F2C),
                    size: 24,
                  ),
                ),
                Expanded(
                  child: RichText(
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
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
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 14,
                                      color: Color(0xff1D1F2C),
                                    ))
                      ])),
                ),
              ],
            ),
            SizedBox(
              height: 32,
            ),
            Text(
              "User Details",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: Color(0xFF1D1F2C), fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 16),
            //UserInfoTile(),
            SizedBox(height: 32),
            Text(
              "All batteries",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontSize: 18, color: Color(0xFF1D1F2C)),
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 344,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(20)),
              child: Scrollbar(
                controller: controller1,
                interactive: true,
                thumbVisibility: true,
                scrollbarOrientation: ScrollbarOrientation.bottom,
                child: SingleChildScrollView(
                  controller: controller1,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: 1000,
                    child: buildProductInfoColumn(products),
                  ),
                ),
              ),
            ),
            SizedBox(height: 32),
            Text(
              "Requested for Warranty",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontSize: 18, color: Color(0xFF1D1F2C)),
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 216,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Scrollbar(
                controller: controller2,
                interactive: true,
                thumbVisibility: true,
                scrollbarOrientation: ScrollbarOrientation.bottom,
                child: SingleChildScrollView(
                  controller: controller2,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: 1000,
                    child: buildProductInfoColumn(products),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column buildProductInfoColumn(List<Map<String, dynamic>> products) {
    return Column(children: [
      Container(
        decoration: BoxDecoration(
          color: Color(0xFFF6F8FA),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: BodyHeader(),
      ),
      ProductInfo(products: products)
    ]);
  }
}
