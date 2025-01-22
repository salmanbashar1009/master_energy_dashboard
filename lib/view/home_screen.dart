import 'package:battary_warranty_dashboard/Utils/tile_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: MyTileCard(
          imgPath: ("assets/images/user1.png"),
          titleName: "safrid",
          titleDescription: "hekllo",
          timeUpdate: "1 days ago ",
        ));
  }
}
