import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/cart_controller.dart';
import 'package:ujian/routes.dart';

void main() {
  Get.put(CartController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "My Learning App",
      initialRoute: Routes.loginPage,
      getPages: Routes.myPages,
    );
  }
}