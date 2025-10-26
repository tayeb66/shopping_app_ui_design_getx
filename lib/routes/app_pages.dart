import 'package:get/get.dart';
import 'package:shopping_app_ui_design/pages/home_page.dart';
import 'package:shopping_app_ui_design/routes/app_routes.dart';

class AppPages{
  static final List<GetPage<void>> routes = <GetPage<void>>[
    GetPage<void>(name: Routes.homePage, page: ()=> HomePage())
  ];
}