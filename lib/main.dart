import 'package:evently/provider/language_provider.dart';
import 'package:evently/provider/theme_provider.dart';
import 'package:evently/ui/home/tabs/add_event/add_event.dart';
import 'package:evently/ui/home_screen.dart';
import 'package:evently/ui/logain_page/logain_page.dart';
import 'package:evently/util/app_routes.dart';
import 'package:evently/util/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import 'ui/rgister_page/register_page.dart';

void main() {
  //بنضيف changenotiferprovider ikh
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => AppThemeprovider(),
    ),
    ChangeNotifierProvider(
      create: (context) => LanguageProvider(),
    )
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var languageProvider =Provider.of<LanguageProvider>(context);
    var ThemeProvider = Provider.of<AppThemeprovider>(context);
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      locale: Locale(languageProvider.applanguage),
      initialRoute: AppRoutes.homeRoutename,

      routes: {
       AppRoutes.homeRoutename:(_)=>HomeScreen(),
        AppRoutes.logainRoutename:(_)=>LogainPage(),
        AppRoutes.registerRoutename:(_)=>RegisterPage(),
        AppRoutes.addeventRoutename:(_)=>AddEvent(),


      },
      theme: AppTheme.lighttheme,
      darkTheme: AppTheme.darktheme,
      themeMode: ThemeProvider.appTheme,


    );
  }
}




