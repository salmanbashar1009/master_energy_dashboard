import 'package:battary_warranty_dashboard/view/UserProfile/widgets/user_info_tile.dart';
import 'package:battary_warranty_dashboard/view_models/dashboard_menu_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/body_header.dart';
import 'package:battary_warranty_dashboard/view/UserProfile/widgets/product_info.dart';
import 'package:provider/provider.dart';

import '../../view_models/usert_detail_provider.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final usertDetailProvider = context.watch<UsertDetailProvider>();

    final ScrollController controller1 = ScrollController();
    final ScrollController controller2 = ScrollController();

    return Container(
      color: const Color(0xFFECEFF3),
      padding: const EdgeInsets.all(40),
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
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Color(0xFF1D1F2C),
                    size: 24,
                  ),
                ),
                Expanded(
                  child: RichText(
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Warranty Management ",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: const Color(0xffA5A5AB),
                                  ),
                        ),
                        TextSpan(
                          text: "/ Warranty Details",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: const Color(0xff1D1F2C),
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              "User Details",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: const Color(0xFF1D1F2C),
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 16),
            const UserInfoTile(),
            const SizedBox(height: 32),
            Text(
              "All Batteries",
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 18,
                    color: const Color(0xFF1D1F2C),
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 344,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Scrollbar(
                controller: controller1,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: controller1,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: 963,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Table Header
                        Table(
                          columnWidths: const {
                            0: FlexColumnWidth(2),
                            1: FlexColumnWidth(2),
                            2: FlexColumnWidth(1.8),
                            3: FlexColumnWidth(2),
                            4: FlexColumnWidth(1.5),
                            5: FlexColumnWidth(1.2),
                          },
                          children: [
                            TableRow(
                              decoration:  BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                color: Color(0xffF6F6FA),
                              ),
                              children: [
                                _buildHeaderCell('Product Name'),
                                _buildHeaderCell('Serial Number'),
                                _buildHeaderCell('Purchase Date'),
                                _buildHeaderCell('Warranty Left'),
                                _buildHeaderCell('Status'),
                                _buildHeaderCell('Action'),
                              ],
                            ),
                            ...usertDetailProvider
                                    .singleUserData.data?.batteries
                                    ?.map((battery) => _buildDataRow([
                                          battery.name ?? 'N/A',
                                          battery.serialNumber ?? 'N/A',
                                          battery.purchaseDate ?? 'N/A',
                                          battery.warrantyLeft != null
                                              ? '${battery.warrantyLeft?.month ?? 0} months, ${battery.warrantyLeft?.day ?? 0} days'
                                              : 'N/A',
                                          Row(
                                            children: [
                                              ClipOval(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: battery.status ==
                                                            "Active"
                                                        ? Colors.green
                                                        : Colors.amberAccent,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                ),
                                              ),
                                              const SizedBox(width: 8.0),
                                              Text(
                                                battery.status ?? 'Unknown',
                                                style: const TextStyle(
                                                  color: Color(0xff1D1F2C),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  debugPrint(
                                                      'Viewing battery: ${battery.name}');
                                                },
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(6),
                                                  width: 30,
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFFF6F8FA),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: Image.asset(
                                                    "assets/images/view.png",
                                                    width: 16,
                                                    height: 16,
                                                  )
                                                ),
                                              ),
                                              const SizedBox(width: 16.0),
                                              GestureDetector(
                                                onTap: () {},
                                                child: Container(
                                                    padding:
                                                        const EdgeInsets.all(6),
                                                    width: 30,
                                                    height: 30,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xFFF6F8FA),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    child: Image.asset(
                                                      "assets/images/delete.png",
                                                      width: 16,
                                                      height: 16,
                                                    )),
                                              ),
                                            ],
                                          ),
                                        ]))
                                    .toList() ??
                                [],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "Requested for Warranty",
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 18,
                    color: const Color(0xFF1D1F2C),
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 344,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Scrollbar(
                controller: controller2,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: controller2,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: 963,
                    child: Column(
                      children: [
                        // Table Header
                        Table(
                          columnWidths: const {
                            0: FlexColumnWidth(2),
                            1: FlexColumnWidth(2),
                            2: FlexColumnWidth(2),
                            3: FlexColumnWidth(2),
                            4: FlexColumnWidth(1),
                            5: FlexColumnWidth(2),
                          },
                          children: [
                            TableRow(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                color: Color(0xffF6F6FA),
                              ),
                              children: [
                                // _buildHeaderCell('Product Name'),
                                _buildHeaderCell('Serial Number'),
                                _buildHeaderCell('Purchase Date'),
                                //_buildHeaderCell('Warranty Left'),
                                _buildHeaderCell('Status'),
                                _buildHeaderCell('Action'),
                              ],
                            ),
                            ...usertDetailProvider
                                    .singleUserData.data?.warranties
                                    ?.map((battery) => _buildDataRow([
                                          //  battery.name ?? 'N/A',
                                          battery.serialNumber ?? 'N/A',
                                          battery.requestDate ?? 'N/A',
                                          // battery.warrantyLeft != null
                                          //     ? '${battery.warrantyLeft?.month ?? 0} months, ${battery.warrantyLeft?.day ?? 0} days'
                                          //     : 'N/A',
                                          Row(
                                            children: [
                                              ClipOval(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: battery.status ==
                                                            "Active"
                                                        ? Colors.green
                                                        : Colors.amberAccent,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                ),
                                              ),
                                              const SizedBox(width: 8.0),
                                              Text(
                                                battery.status ?? 'Unknown',
                                                style: const TextStyle(
                                                  color: Color(0xff1D1F2C),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {},
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(6),
                                                  width: 30,
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFFF6F8FA),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: Image.asset(
                                                    "assets/images/view.png",
                                                    width: 16,
                                                    height: 16,
                                                  )
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              GestureDetector(
                                                onTap: () {},
                                                child: Container(
                                                    padding:
                                                        const EdgeInsets.all(6),
                                                    width: 30,
                                                    height: 30,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xFFF6F8FA),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    child: Image.asset(
                                                      "assets/images/delete.png",
                                                      width: 16,
                                                      height: 16,
                                                    )),
                                              ),
                                            ],
                                          ),
                                        ]))
                                    .toList() ??
                                [],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xff1D1F2C),
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }

  TableRow _buildDataRow(List<dynamic> cells) {
    return TableRow(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xffE9E6F5), width: 1),
        ),
      ),
      children: cells.map((cell) {
        if (cell is Row) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: cell,
          );
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            cell,
            textAlign: TextAlign.left,
            style: const TextStyle(
              color: Color(0xff1D1F2C),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

// Column buildProductInfoColumn(List<Map<String, dynamic>> products) {
//
//   return Column(
//     children: [
//       Container(
//         decoration: const BoxDecoration(
//           color: Color(0xFFF6F8FA),
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(10),
//             topRight: Radius.circular(10),
//           ),
//         ),
//         child: const BodyHeader(),
//       ),
//       ProductInfo(products: products),
//     ],
//   );
//
// }
}
