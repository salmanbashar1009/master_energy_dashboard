import 'package:flutter/material.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({
    super.key,
    required this.products,
  });

  final List<Map<String, dynamic>> products;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: SingleChildScrollView(
      child: Table(
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(1.5),
            2: FlexColumnWidth(1),
            3: FlexColumnWidth(1.5),
            4: FlexColumnWidth(1),
            5: FlexColumnWidth(1),
          },
          children: products
              .map((product) => TableRow(
                    decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(color: Color(0xFFF1F2F4)))),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16, top: 16, bottom: 16, right: 8),
                        child: Text(product['Product Name'],
                            style: TextStyle(color: Color(0xFF1D1F2C))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        child: Text(product['Serial Number'],
                            style: TextStyle(color: Color(0xFF1D1F2C))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        child: Text(product['Issue Date'],
                            style: TextStyle(color: Color(0xFF1D1F2C))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        child: Text(product['Warranty Left'],
                            style: TextStyle(color: Color(0xFF1D1F2C))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: product["Status"] == "Active"
                                      ? Color(0xFF14AE5C)
                                      : Color(0xFFFFB53E)),
                            ),
                            SizedBox(
                              width: 6,
                            ),
                            Text(
                              product['Status'],
                              style: TextStyle(color: Color(0xFF1D1F2C)),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 8, top: 16, bottom: 16, right: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Spacer(),
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                  height: 30,
                                  width: 30,
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF6F8FA),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Image.asset(
                                    "assets/images/view.png",
                                    fit: BoxFit.contain,
                                    width: 16,
                                    height: 16,
                                  )),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                debugPrint("Delete action tapped");
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF6F8FA),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Image.asset(
                                  "assets/images/delete.png",
                                  fit: BoxFit.contain,
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                            ),
                            Spacer()
                          ],
                        ),
                      ),
                    ],
                  ))
              .toList()),
    ));
  }
}
