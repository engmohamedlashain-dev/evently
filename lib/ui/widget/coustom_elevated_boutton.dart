import 'package:flutter/material.dart';

import '../../util/app_colors.dart';
import '../../util/app_style.dart';

class CoustomElevatedBoutton extends StatelessWidget {
  String bouttontext;
VoidCallback onpressed;
   CoustomElevatedBoutton({super.key
  ,required this.onpressed
     ,required this.bouttontext
   });

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(
          vertical: height*.02,
      horizontal: width*.03),
      child: ElevatedButton(

          style:ElevatedButton.styleFrom(
            backgroundColor: AppColors.primarylight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),

            )
          ) ,

          onPressed: onpressed,


          child: Text(bouttontext,style: AppStyle.medum20white,)),


    );
  }
}
