import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(25.0),
      child: Row(
        children: [
          Icon(
            Icons.sort,
            size: 30,
            color: Color(0xFF4c53A5),
          ),
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text("DP Shop",style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold),),
          ),
          Spacer(),
          Badge(
            backgroundColor: Colors.red,
            padding: EdgeInsets.all(7),
            label: Text("4"),
            textColor: Colors.white,
            child: GestureDetector(
              onTap: (){},
              child: Icon(Icons.shopping_bag_outlined,size: 32,),
            ),
          )
        ],
      ),
    );
  }
}
