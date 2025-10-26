import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app_ui_design/routes/app_pages.dart';
import 'package:shopping_app_ui_design/routes/app_routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.white
      ),
      initialRoute: Routes.homePage,
      getPages: AppPages.routes,

    );
  }
}

