import 'package:battary_warranty_dashboard/Utils/tileCard.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: MyTilecard(
          imgpath: ("assets/images/user1.png"),
          titleName: "safrid",
          titleDiscription: "hekllo",
          TimeUpdate: "1 days ago ",
        ));
  }
}
