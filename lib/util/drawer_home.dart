import 'package:flutter/material.dart';
import 'package:islamic/util/app_colors.dart';
import 'package:islamic/util/app_style.dart';

import 'drwaer_item.dart';

class DrawerHome extends StatelessWidget {
  const DrawerHome({super.key});



  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
child: Column(
  children: [
    Container(
alignment: Alignment.center,
      width: double.infinity,
      height: height*0.25,
      color: AppColors.black,
      child: Text("News App" , style: AppStyle.bold24pwhite,),
    ),

    DrwaerItem(title: "Go To Home", symb: Icon(Icons.home)),
    Divider(
      color: AppColors.black,
      thickness: 2,
      indent: width*.04,
      endIndent: width*.04,
    ),
    DrwaerItem(title: "Theme", symb: Icon(Icons.mode)),
    Divider(
      color: AppColors.black,
      thickness: 2,
      indent: width*.04,
      endIndent: width*.04,
    ),
    DrwaerItem(title: "Language", symb: Icon(Icons.language)),

  ],
),
    );
  }
}
