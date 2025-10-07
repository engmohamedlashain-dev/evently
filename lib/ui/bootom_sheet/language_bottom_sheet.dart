import 'package:evently/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../util/app_style.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider =Provider.of<LanguageProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return

      Padding(
        padding:  EdgeInsets.symmetric(

        horizontal: width * 0.04,
        vertical: height * 0.04,
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min, // ✅ أهم سطر

        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () {
languageProvider.changelanguage('en');
print(languageProvider);
            },

            child: languageProvider.applanguage== 'en'
                ?
            getselectlanguage(
                textlang: AppLocalizations.of(context)!.engliesh)
                :
                getunselectlanguage( textlang: AppLocalizations.of(context)!.engliesh)),



          SizedBox(height: height*.02,),
          InkWell(
              onTap: () {
                languageProvider.changelanguage('ar');
                print( languageProvider.applanguage);
              },

              child: languageProvider.applanguage== 'ar'
                  ?
              getselectlanguage(
                  textlang: AppLocalizations.of(context)!.arabic)
                  :
              getunselectlanguage( textlang: AppLocalizations.of(context)!.arabic)),
        ],
            ),
      );
  }

Widget  getselectlanguage({required String textlang}) {
    return    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textlang,

        style: AppStyle.bold20primry,
      ), Icon(Icons.check)],
    );
  }

  getunselectlanguage({required String textlang}) {

    return

        Text(textlang, style: AppStyle.bold20black);

  }
}
