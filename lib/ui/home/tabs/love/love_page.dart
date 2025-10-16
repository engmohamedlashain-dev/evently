import 'package:evently/ui/widget/coustom_form_filed.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../home/event_item.dart';

class LovePage extends StatelessWidget {
   LovePage({super.key});
  TextEditingController searchController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return SafeArea(
        child:
        Scaffold(
          body: Column(
          
            children: [
              Container(

                child:
                CoustomFormFiled(
                  borderSideColor: AppColors.primarylight,
                  hintText:AppLocalizations.of(context)!.search ,
                  hintStyle:AppStyle.bold16blue ,
                  prifexicon:Icon(Icons.search,size: 30,color: AppColors.primarylight,),
                  controller: searchController,
                )
          //       TextField(
          // cursorColor: AppColors.primarylight,
          //
          //         decoration: InputDecoration(
          //           hintText: 'Search for Event',
          //          hintStyle: AppStyle.bold16blue,
          //             prefixIcon: Padding(
          //               padding: EdgeInsets.symmetric(
          //                 horizontal: width * .03,
          //                 vertical: height * .01,
          //               ),
          //             child: Icon(Icons.search,size: 30,color: AppColors.primarylight,),
          //           ) ,
          //
          //           enabledBorder: OutlineInputBorder(
          //             borderRadius: BorderRadius.circular(15),
          //             borderSide: BorderSide(
          //               color: AppColors.primarylight
          //                   ,
          //               width: 1
          //             )
          //
          //           ),
          //           focusedBorder:  OutlineInputBorder(
          //               borderRadius: BorderRadius.circular(15),
          //               borderSide: BorderSide(
          //                   width: 1,
          //                   color: AppColors.primarylight
          //               )
          //
          //           )
          //
          //         ),
          //       ),
              ),
              Expanded(child: ListView.separated(itemBuilder: (context, index) {
                return EventItem();
              },
                  separatorBuilder: (context, index) => SizedBox(width: width*.01,),
                  itemCount: 10))
            ],
          ),
        )


    );
  }
}
