import 'package:flutter/material.dart';

import '../../util/app_colors.dart';
import '../../util/app_style.dart';
typedef  Onvalidator = String? Function(String?)?;
class CoustomFormFiled extends StatelessWidget {
  Color borderSideColor;
  String? hintText;
  int? maxline;
  TextStyle? hintStyle;
  String? labelText;
  TextStyle? labelStyle;
  Widget? prifexicon;
  String? obscuringCharacter;
  Widget? suffixIcon;
  bool obscureText;
  TextInputType keyBordTyype;
  TextEditingController controller;
  Onvalidator validator;
   CoustomFormFiled({super.key,
     this.borderSideColor= AppColors.gray,
     this.hintText,
     this.hintStyle ,
     this.labelText,
     this.labelStyle,
     this.prifexicon,
     this.suffixIcon,
     this.validator,
     required this.controller,
     this.obscureText= false,
     this.keyBordTyype =TextInputType.text,
     this.obscuringCharacter,
     this.maxline,

   });

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return

      Padding(
        padding: EdgeInsets.symmetric(
          vertical: height*.01,

      ),
        child: TextFormField(
           maxLines: maxline?? 1,
          decoration: InputDecoration(
            enabledBorder:buildDecorationInput(borderSideColor: borderSideColor),
            focusedBorder:buildDecorationInput(borderSideColor: borderSideColor),
            errorBorder: buildDecorationInput(borderSideColor: AppColors.red),
            focusedErrorBorder: buildDecorationInput(borderSideColor: AppColors.red),
            errorStyle: AppStyle.medium16primary.copyWith(
              color: AppColors.red,
            ),
            hintText:hintText ,
            hintStyle: hintStyle ?? AppStyle.medium16gray,
            labelText:labelText,

            labelStyle: labelStyle ?? AppStyle.medium16gray,
            prefixIcon: prifexicon,
            suffixIcon:suffixIcon,
          ),
          validator: validator,
          controller: controller,
          keyboardType: keyBordTyype,
          obscureText: obscureText,
obscuringCharacter: obscuringCharacter?? '.',
        ),

      )
      ;
  }
  OutlineInputBorder buildDecorationInput({required Color borderSideColor}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: borderSideColor,
        width: 3,

      )
    );
  }
}
