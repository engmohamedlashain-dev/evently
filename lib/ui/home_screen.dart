import 'package:evently/ui/home/tabs/home/home_page.dart';
import 'package:evently/ui/home/tabs/love/love_page.dart';
import 'package:evently/ui/home/tabs/map/map_page.dart';
import 'package:evently/ui/home/tabs/profile/profile_tab.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../util/app_colors.dart';

class HomeScreen extends StatefulWidget {
  static const String routename='home_screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectIndex = 0;
  List<Widget> Tbs=[
    HomePage(),
    MapPage(),
    LovePage(),

    ProfileTab(),

  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Tbs[selectIndex],

bottomNavigationBar: BottomNavigationBar(
  currentIndex: selectIndex,
onTap: (index) {
  selectIndex =index;
  setState(() {

  });
},
backgroundColor: Theme.of(context).primaryColor,

    items: [

      buildNavigationBarItem(selecticon: AppAssets.homeActive,
          unselecticon: AppAssets.icHome,
          index: 0, label: AppLocalizations.of(context)!.home),
      buildNavigationBarItem(

          selecticon: AppAssets.mapActive,
          unselecticon: AppAssets.icMap,


          index: 1, label: AppLocalizations.of(context)!.map),
      buildNavigationBarItem(
          selecticon: AppAssets.loveActive,
          unselecticon: AppAssets.icFavorite,


      index: 2, label: AppLocalizations.of(context)!.favorite),

      buildNavigationBarItem(

          selecticon: AppAssets.profileActive,
          unselecticon: AppAssets.icProfile



          , index: 3, label: AppLocalizations.of(context)!.profile),



]),

        floatingActionButton: FloatingActionButton(

          backgroundColor: Theme.of(context).primaryColor,
          shape:


          RoundedRectangleBorder(
            side: BorderSide(
              color: AppColors.white,
              width: 4
            ),
            borderRadius: BorderRadius.circular(50)
          ),
          onPressed: () {
            Navigator.of(context).pushNamed(AppRoutes.addeventRoutename);
          },
          child: Icon(
            Icons.add,
            size: 30,

            color: AppColors.white,
          ),
        ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }



  BottomNavigationBarItem buildNavigationBarItem(
      {required int index,
      required String label,
      required String selecticon,
      required String unselecticon}) {

    return    BottomNavigationBarItem(
        icon: ImageIcon(AssetImage(

            selectIndex == index ? selecticon : unselecticon)),
        label: label);


  }
}
