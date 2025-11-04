import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app_ui_design/widgets/categories_widget.dart';
import 'package:shopping_app_ui_design/widgets/home_app_bar.dart';
import 'package:shopping_app_ui_design/widgets/item_widget.dart';

class HomePage extends GetView<HomePageController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(()=> HomePageController());
    return Scaffold(
      body: ListView(
        shrinkWrap: true,
        children: [
          HomeAppBar(),
          Container(
            padding: EdgeInsets.only(top: 15.0),
            decoration: BoxDecoration(
              color: Color(0xFFEDECF2),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35.0),
                topRight: Radius.circular(35.0)
              )
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Search here......",
                      contentPadding: EdgeInsets.only(left: 10.0),
                      suffixIcon: Icon(Icons.camera_alt,color: Colors.black,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(35.0),
                        borderSide: BorderSide.none
                      )
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  margin: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 10,
                  ),
                  child: Text("Categories",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Color(0xFF4c53A5)),),
                ),
                Categories(),
                Container(
                  alignment: Alignment.centerLeft,
                  margin: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
                  child: Text("Best Selling",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Color(0xFF4C53A5)),),
                ),
                ItemWidget()
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Color(0xFF4C53A5),
        onTap: (index){},
        items: [
          Icon(Icons.home,size: 30,color: Colors.white,),
          Icon(CupertinoIcons.cart_fill,size: 30,color: Colors.white,),
          Icon(Icons.list,size: 30,color: Colors.white,),
        ],
      ),
    );
  }
}

class HomePageController extends GetxController{

}
