import 'package:evently/ui/home/tabs/home/event_item.dart';
import 'package:evently/ui/home/tabs/home/tabbar_listview.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../../provider/language_provider.dart';
import '../../../../provider/theme_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectIndex =0;
  @override
  Widget build(BuildContext context) {

    List<String> listEventTabs=[
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthDay,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.exhabition,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,

    ];
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    var ThemeProvider = Provider.of<AppThemeprovider>(context);
    var languageProvider =Provider.of<LanguageProvider>(context);
    return
     Scaffold(

       appBar: AppBar(
toolbarHeight: height*.10,


title: Row(

  children: [

    Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.welcome_back,style: AppStyle.regualr14white,),
        Text('Mohamed lashain',style: AppStyle.bold20white,),


      ],
    ),
    Spacer(),
    InkWell(

        onTap: () {
          ThemeProvider.appTheme== ThemeMode.dark?

          ThemeProvider.changeTheme(ThemeMode.light):
          ThemeProvider.changeTheme(ThemeMode.dark)
          ;
          print('language is :${ThemeProvider.appTheme}');
        },
        child:

        ImageIcon(AssetImage(AppAssets.iconTheme),color: AppColors.white,)),
    SizedBox(width: width*.02,),

    InkWell(

      onTap: () {
        languageProvider.applanguage == 'en'?
        languageProvider.changelanguage('ar'):
        languageProvider.changelanguage('en');
        print('language is :${languageProvider.applanguage}');
      },
      child: Container(
      margin: EdgeInsets.only(

      left: width*.02,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width*.02,
        vertical: height*.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.white,


      ),
        child:
        languageProvider.applanguage == 'en'?

        Text('EN',style: AppStyle.bold14blue,):

        Text('AR',style: AppStyle.bold14blue,)
      ),
    )



  ],
),

      bottom: AppBar(

        toolbarHeight: height*.11,
        title: Column(
          children: [
            Row(
              children: [
                Image.asset(AppAssets.icMap),
                Text('Eggypt , Cairo',style: AppStyle.medium16white),


              ],



            ),
            SizedBox(height: height*.02,),

            DefaultTabController(length: 8, child:

            TabBar(
              indicatorColor:Colors.transparent,
                dividerColor: Colors.transparent,
                isScrollable: true,
                tabAlignment:TabAlignment.start,
                labelPadding: EdgeInsets.zero,
                onTap: (index) {
                 selectIndex =index;
                 setState(() {

                 });
                },
                tabs:
            listEventTabs.map((eventName){
              return TabbarListview(
                  isSelect: selectIndex == listEventTabs.indexOf(eventName),
                  selectedngcolor: AppColors.white,
                  seletedtextStyle: AppStyle.medium16primary,
                  unseletedtextStyle: AppStyle.medium16white,


                  eventName: eventName);
            }
            ).toList()
            )
            ),
          ],
        ),

      ),

         ),

       body: Column(
         children: [
           Expanded(child: ListView.separated(itemBuilder: (context, index) {
             return EventItem();
           },
               separatorBuilder: (context, index) => SizedBox(width: width*.01,),
               itemCount: 10))
         ],
       )
       );


  }
}
