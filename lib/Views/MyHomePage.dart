import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gpay/Controller/MyHomeController.dart';
import 'package:gpay/helper/searchbar.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});
  final MyHomeController controller = Get.put(MyHomeController());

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
      body: Obx(() {
        final users = controller.data.value?.users ?? [];

        if (controller.isLoading.value && users.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (users.isEmpty) {
          return const Center(child: Text("No Users Found"));
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (!controller.isLoading.value &&
                controller.hasMore &&
                scrollInfo.metrics.pixels ==
                    scrollInfo.metrics.maxScrollExtent) {
              controller.fetchUsers(loadMore: true);
            }
            return true;
          },
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Image.asset("images/gPay/gp_game_img.jpg"),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    MoneyWidget(
                      "images/gPay/gp_upi_id.png",
                      "Scan any\nQR code",
                    ),
                    MoneyWidget(
                      "images/gPay/gp_phone_number.png",
                      "Pay\nanyone",
                    ),
                    MoneyWidget(
                      "images/gPay/gp_benk_transfer.png",
                      "Bank\ntransfer",
                    ),
                    MoneyWidget(
                      "images/gPay/gp_self_transfer.png",
                      "Mobile\nrecharge",
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    "People",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisExtent: 70,
                  ),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return MoneyWidget(
                      user.image ?? "P",
                      user.firstName ?? "Unknown",
                      isCircle: true,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
