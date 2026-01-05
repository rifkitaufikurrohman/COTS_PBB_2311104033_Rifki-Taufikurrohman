import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_cots/design_system/design_system.dart';
import 'package:flutter_cots/routes/app_pages.dart';
import 'package:flutter_cots/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter COTS',
      theme: DesignSystem.theme,
      initialRoute: AppRoutes.beranda,
      getPages: AppPages.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}