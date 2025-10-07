import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


import 'package:provider/provider.dart';

import '../../provider/theme_provider.dart';
import '../../util/app_colors.dart';
import '../../util/app_style.dart';
import '../../util/app_theme.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
//**** عملنا اوبجكت var provider dot opratero context وخدت تامبلت تكست applanguage */
    var ThemeProvider = Provider.of<AppThemeprovider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.04,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              //to chane language to engliesh
              ThemeProvider.changeTheme(ThemeMode.dark);
            },
            child: ThemeProvider.appTheme == ThemeMode.dark
                ? getselectedlanguage(
                texttheme: AppLocalizations.of(context)!.dark)
                : getunselectedlanguagw(
                texttheme: AppLocalizations.of(context)!.dark),
          ),
          SizedBox(
            height: height * 0.02,
          ),
          InkWell(
            onTap: () {
              //to chane language to arabic
              ThemeProvider.changeTheme(ThemeMode.light);
            },
            child: ThemeProvider.appTheme == ThemeMode.light
                ? getselectedlanguage(
                texttheme: AppLocalizations.of(context)!.light)
                : getunselectedlanguagw(
                texttheme: AppLocalizations.of(context)!.light),
          )
        ],
      ),
    );
  }

  Widget getselectedlanguage({required String texttheme}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          texttheme,
          style: AppStyle.bold20primry,
        ),
        Icon(
          Icons.check,
          color: AppColors.primarylight,
          size: 35,
        )
      ],
    );
  }

  Widget getunselectedlanguagw({required String texttheme}) {
    return Text(
      texttheme,
      style: AppStyle.bold20black,
    );
  }

  bool isdark() {
    return AppTheme == ThemeMode.dark;
  }
}
