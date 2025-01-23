import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_models/all_warranty_provider.dart';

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
        Transform.translate(
          offset: Offset(-1, 0),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 16.h,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: const Color(0xffE9E9EA),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Product Name"),
                  Text("Serial Number"),
                  Text("Warranty Left"),
                  Text("Status"),
                  Text("          Action"),
                ],
              ),
            ),
          ),
        ),

        // Warranty List
        Expanded(
          child: ListView.builder(
            itemCount: allWarrantyProvider.batteryData.length,
            itemBuilder: (context, index) {
              final battery = allWarrantyProvider.batteryData[index];

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey,
                        width: 1.w,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        battery["Product Name"] ?? "N/A",
                        textAlign: TextAlign
                            .start, // or TextAlign.left, TextAlign.right, etc.
                      ),
                      Text(
                        battery["Serial Number"] ?? "N/A",
                        textAlign: TextAlign.start,
                      ),
                      Text(
                        "${battery["Warranty Left"]} months",
                        textAlign: TextAlign.start,
                      ),
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              height: 6,
                              width: 6,
                              decoration: BoxDecoration(
                                color: battery["Status"] == "Active"
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ),
                          SizedBox(width: 7),
                          Text(battery["Status"] ?? "N/A"),
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              allWarrantyProvider.toggleDetailsShow();
                              allWarrantyProvider.setBattery(index);
                            },
                            child: Container(
                              height: 32,
                              width: 32,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: const Color(0xffE9E9EA),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(Icons.remove_red_eye, size: 15),
                            ),
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              allWarrantyProvider.deleteBattery(index);
                            },
                            child: Container(
                              height: 32,
                              width: 32,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: const Color(0xffE9E9EA),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(Icons.delete,
                                  color: Colors.red, size: 15),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
