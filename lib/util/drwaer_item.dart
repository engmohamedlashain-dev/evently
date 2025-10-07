import 'package:flutter/material.dart';

class DrwaerItem extends StatelessWidget {
  Icon symb;
  String title;
   DrwaerItem({super.key ,required this.title , required this.symb});

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return
      Padding(
      padding:  EdgeInsets.symmetric(

        horizontal: width*.04,
        vertical: height *0.02,
      ),
      child: Row(

        children: [

          symb,
          SizedBox(width: width*0.04,),
          Text(title),
        ],
      ),
    );
  }
}
