import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:evently/util/app_theme.dart';

import 'package:flutter/material.dart';

class TabbarListview extends StatelessWidget {
  bool isSelect;
  String eventName;
  Color? borderColor;
  Color selectedngcolor;
  TextStyle seletedtextStyle;
  TextStyle unseletedtextStyle;

   TabbarListview({super.key, required this.isSelect ,required this.eventName
   ,this.borderColor
,required this.selectedngcolor
     ,required this.seletedtextStyle
     ,required this.unseletedtextStyle


   });

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: width*.02
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width*.04,
        vertical: height*.01
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          color: borderColor?? Theme.of(context).focusColor,
          width: 2
        ),

        color: isSelect?selectedngcolor:
            Colors.transparent

      ),
      child:Text(eventName,
      style:
      isSelect?
      seletedtextStyle:

      unseletedtextStyle
      ) ,
    );
  }
}
