import 'package:flutter/material.dart';
import 'package:gpay/helper/searchbar.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Searchbar(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: CircleAvatar(),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 200,
            width: double.infinity,
            child: Image.asset("images/gPay/gp_game_img.jpg"),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              MoneyWidget('images/gPay/gp_upi_id.png', "Scan any\nQR code"),
              MoneyWidget('images/gPay/gp_phone_number.png', "Pay\nanyone"),
              MoneyWidget('images/gPay/gp_benk_transfer.png', "Bank\ntransfer"),
              MoneyWidget(
                'images/gPay/gp_self_transfer.png',
                "Mobile\nrecharge",
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0, right: 10, left: 10),
            child: Text(
              "People",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              textAlign: TextAlign.start,
            ),
          ),

          MoneyWidget("images/gPay/gp_upi_id.png", "Pankaj", isCircle: true),
        ],
      ),
    );
  }
}
