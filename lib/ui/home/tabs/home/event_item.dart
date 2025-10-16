import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Container(

      margin: EdgeInsets.symmetric(
        vertical: width*.02,
        horizontal: height*.02
      ),

      height: height*.31 ,
      width: double.infinity,
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(15),

       border: Border.all(
         color: AppColors.primarylight
       ),
        image:
          DecorationImage(
          image: AssetImage(AppAssets.scaince),
            fit: BoxFit.fill
        ),

      ),
      child: Column(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
margin: EdgeInsets.symmetric(
  vertical: height*.02,
  horizontal: width*.01,

),
            padding: EdgeInsets.symmetric(
                horizontal: width*.003,
              vertical: height*.003

            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: AppColors.white
            ),
            child: Column(

              children: [
                Text('21',
                style: AppStyle.bold16blue,

                ),
                Text('NOV',style: AppStyle.bold16blue,)
              ],
            ),
          ),

          Container(
alignment: Alignment.bottomCenter,
margin: EdgeInsets.symmetric(
  horizontal: width*.02,
    vertical: height*.02
),
            padding: EdgeInsets.symmetric(
                horizontal: width*.03,
                vertical: height*.01
            ),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.white
            ),


            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('This is a Birthday Party ',style: AppStyle.bold16black)),
                InkWell(
                  onTap: () {
                    
                    print('like and deslike');
                  },
                  child: Image.asset(AppAssets.icFavorite,
                  color: AppColors.primarylight,),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
