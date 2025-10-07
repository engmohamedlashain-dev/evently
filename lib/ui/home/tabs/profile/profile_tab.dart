import 'package:evently/ui/bootom_sheet/language_bottom_sheet.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../bootom_sheet/theme_bootom_sheet.dart';
class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
title: Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Image.asset(AppAssets.route),
    Column(
       children: [

         Text('Srarh yousry',
           style: AppStyle.bold20white,),
          Text('sarahlove_mohamed@gmail.com',
            style: AppStyle.bold14white,
          ),



       ],
    )

  ],
),
        backgroundColor: AppColors.primarylight,
        toolbarHeight:height* .20,

        shape:RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(60),
          )
        )
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.04,

        ),
        child: Column(

         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.language,
            style: TextTheme.of(context).titleMedium,),

            Container(
              margin: EdgeInsets.symmetric(
                vertical: height * 0.02,
              ),
              padding: EdgeInsets.symmetric(
                vertical: height * .01,
                horizontal: width * .03,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),

                border: Border.all(
                  color: AppColors.primarylight,
                  width: 2


                )
              ),
              child: InkWell(
                onTap: () {
                  showLanguageBotoomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Text(AppLocalizations.of(context)!.arabic,
                    style: AppStyle.bold20primry,


                  ),

                   Icon(Icons.arrow_drop_down_outlined,
                   size: 35,
                     color: AppColors.primarylight,

                   ),
                  ],
                ),
              ),
            ),
            Text(AppLocalizations.of(context)!.them,
              style: TextTheme.of(context).titleMedium,),
            Container(
              margin: EdgeInsets.symmetric(
                vertical: height * 0.02,
              ),
              padding: EdgeInsets.symmetric(
                vertical: height * .01,
                horizontal: width * .03,
              ),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(
                      color: AppColors.primarylight,
                      width: 2


                  )
              ),
              child:
              InkWell(
                onTap:() {
                  showThemeBottomSheet();
                } ,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLocalizations.of(context)!.dark,
                      style: AppStyle.bold20primry,
                
                
                    ),
                
                    Icon(Icons.arrow_drop_down_outlined,
                      size: 35,
                      color: AppColors.primarylight,
                
                    ),
                  ],
                ),
              ),
            ),
           Spacer(),
          Container(
  width: double.infinity,

  padding: EdgeInsets.symmetric(
  vertical: height*0.02,
    horizontal: height*0.02


  ),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20)
        ,color: AppColors.red,
  ),

  child: Row(

    children: [
      Icon(Icons.logout,
color: AppColors.white,
        size: 35,

      ),
      SizedBox(width: width*.02,),
      Text('logout',style:
        AppStyle.bold24pwhite,),

    ],
  ),

)

          ],
        ),
      ),
    );
  }

  void showLanguageBotoomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
        context: context,
        builder:(context) =>ThemeBottomSheet(),
    );
  }
}
