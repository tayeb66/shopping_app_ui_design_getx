import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_app_ui_design/routes/app_routes.dart';
import 'package:shopping_app_ui_design/widgets/text_widget.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 0.68,
      shrinkWrap: true,
      children: [
        for(int i = 1; i<8; i++)
        Container(
          padding: EdgeInsets.only(left: 15,right: 15,top: 10),
          margin: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            children: [
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xFF4C53A5),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Text("-50%",style: TextStyle(fontSize: 14,color: Colors.white,fontWeight: FontWeight.bold),),
                    ),
                    Icon(
                      Icons.favorite_border,
                      color: Colors.red,
                    )
                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: GestureDetector(
                  onTap: (){},
                  child: Container(
                    margin: EdgeInsets.all(10),
                    child: Image.asset("images/$i.png",height: 120,width: 120),
                    /*decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("images/1.png"))
                    ),*/
                  ),
                ),
              ),
              Flexible(
                child: Container(
                  padding: EdgeInsets.only(bottom: 8),
                  alignment: Alignment.centerLeft,
                  child: Text("Product Title",style: TextStyle(fontSize: 18,color: Color(0xFF4C53A5,),fontWeight: FontWeight.bold),),
                ),
              ),
              Flexible(
                child: Container(
                  alignment: Alignment.centerLeft,
                  child: TextWidget(title: "Write description of product", size: 15.0, color: Color(0xFF4C53A5), fontWeight: FontWeight.bold),
                ),
              ),
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(title: "\$55", size: 16, color: Color(0xFF4C53A5), fontWeight: FontWeight.bold),
                    GestureDetector(
                      onTap: (){
                        Get.toNamed(Routes.cartPage);
                      },
                        child: Icon(Icons.shopping_cart_checkout,color: Color(0xFF4C53A5),))
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
