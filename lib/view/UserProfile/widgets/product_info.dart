import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.text1, required this.text2, required this.text3, required this.text4, required this.icon1, required this.iconColor1, required this.icon2,  required this.iconColor2,required this.onTapView,required this.onTapDelete});

  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final IconData icon1;
  final IconData ? icon2;
  final Color iconColor1;
  final Color iconColor2;
  final VoidCallback onTapView;
  final VoidCallback onTapDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFE9E9EA),

            ),
          )
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(child: Text(text1)),

            Expanded(child: Text(text2)),

            Expanded(child: Text(text3)),

            Expanded(child: Text(text4)),
            Text(text4),
            Wrap(
              children: [
                buildIconContainer(icon1,iconColor1,onTapView),
                SizedBox(width: 10,),
                buildIconContainer(icon2!,iconColor2,onTapDelete),
              ],
            ),

          ],
        ),
      ),
    );
  }

  GestureDetector buildIconContainer(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(
                    8),
              ),
              child: Center(child:  Icon(
                  icon,color: color, size: 16)),
            ),
    );
  }
}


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
                  5: FlexColumnWidth(0.5),
                },
                children: products
                    .map((product) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                      Text(product['Product Name']),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                      Text(product['Serial Number']),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(product['Issue Date']),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                      Text(product['Warranty Left']),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product['Status'],
                        style: TextStyle(
                          color: product['Status'] ==
                              'Active'
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.visibility,
                          color: Colors.grey,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.delete,
                          color: Colors.grey,
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ))
                    .toList())));
  }
}