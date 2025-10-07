import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier{
  String applanguage = 'en';

void changelanguage(String newlanguage){
 if(applanguage==newlanguage){
   return;
 }
 applanguage=newlanguage;
 notifyListeners() ;

}



}