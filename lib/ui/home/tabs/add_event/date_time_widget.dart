import 'dart:ffi';

import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';

class DateTimeWidget extends StatelessWidget {
  Icon icondateortime;
  String choseDateOrTime;
  String eventDateOrTime;
  VoidCallback onPressed;
   DateTimeWidget({super.key
  ,required this.icondateortime,
     required this.choseDateOrTime,
     required this.eventDateOrTime,
     required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween ,
        children: [
icondateortime,
          SizedBox(width: width*.02,),
          Text(eventDateOrTime,style: AppStyle.medium16black,),

          Spacer(),
      TextButton(onPressed: onPressed, child: Text(choseDateOrTime,style: AppStyle.medium16primary,))
         
        ],
      )
      ;
  }
}
