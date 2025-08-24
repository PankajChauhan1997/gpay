import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gpay/Views/MyHomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPay',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: splashScreen(),
    );
  }
}

class splashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => MyHomePage());
    });
    return
    // SafeArea(
    //   child:
    Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Image.asset("images/gPay/gp_app_icon.png", height: 120),
          ),
          Positioned(
            bottom: 40,
            child: Text(
              "GPay",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
