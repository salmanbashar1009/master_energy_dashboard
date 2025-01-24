import 'package:battary_warranty_dashboard/view/warentyClaim/warrantyClaim.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/all_warranty_provider.dart';
import '../UserProfile/widgets/body_header.dart';
import '../UserProfile/widgets/product_info.dart';

class AllWarrantyScreen extends StatelessWidget {
  const AllWarrantyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allWarrantyProvider = context.watch<AllWarrantyProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filter and Search Inputs
        allWarrantyProvider.isFilterPress
            ? Padding(
                padding: const EdgeInsets.all(10.0),
                child: Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(color: Color(0xffFFFFFF)),
                        child: Row(
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Product Name"),
                                  TextField(
                                    controller: allWarrantyProvider
                                        .productNameController, // Bind controller to TextField
                                    onChanged: (value) {
                                      allWarrantyProvider
                                          .updateProductName(value);
                                    },
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: allWarrantyProvider
                                              .productName.isNotEmpty
                                          ? IconButton(
                                              icon: Icon(Icons.cancel),
                                              onPressed: () {
                                                allWarrantyProvider
                                                    .clearProductName();
                                              },
                                            )
                                          : null,
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10.w),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Product Serial"),
                                  TextField(
                                    controller: allWarrantyProvider
                                        .productSerialController, // Bind controller to TextField

                                    onChanged: (value) {
                                      allWarrantyProvider
                                          .updateProductSerial(value);
                                    },
                                    decoration: InputDecoration(
                                      fillColor: Color(0xffFFFFFF),
                                      suffixIcon: allWarrantyProvider
                                              .productSerial.isNotEmpty
                                          ? IconButton(
                                              icon: Icon(Icons.cancel),
                                              onPressed: () {
                                                allWarrantyProvider
                                                    .clearProductSerial();
                                              },
                                            )
                                          : null,
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        borderSide: BorderSide(
                                            color: Color(0xffDFE1E7)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(width: 10.w),
                    ],
                  ),
                ),
              )
            : Text(""),

        // Header Row
        Container(
          width: double.infinity,
          height: 600,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: CupertinoColors.white,
              borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              ProductDetailsHeader(
                  text1: "Product Name",
                  widget: Text("Action"),
                  text2: "Serial Number",
                  text3: "Issue Date",
                  text4: "Warranty Left"),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: allWarrantyProvider.batteryData.length,
                  itemBuilder: (context, index) {
                    final battery = allWarrantyProvider.batteryData[index];
                    return ProductDetails(
                      text1: battery["Product Name"],
                      text2: battery["Serial Number"],
                      text3: battery["Serial Number"],
                      text4: battery["Warranty Left"],
                      icon1: Icons.visibility_outlined,
                      iconColor1: Color(0xFF4A4C56),
                      icon2: Icons.delete_forever_outlined,
                      iconColor2: Color(0xFFEB3D4D),
                      onTapView: () {},
                      onTapDelete: () {},
                    );
                  },
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
