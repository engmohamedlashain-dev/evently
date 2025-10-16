import 'package:evently/ui/widget/coustom_elevated_boutton.dart';
import 'package:evently/ui/widget/coustom_form_filed.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_routes.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';

class LogainPage extends StatefulWidget {
   LogainPage({super.key});

  @override
  State<LogainPage> createState() => _LogainPageState();
}

class _LogainPageState extends State<LogainPage> {
   final formKey = GlobalKey<FormState>();

TextEditingController emailController=TextEditingController(text: 'mohamedlashain@gmail.com');

TextEditingController passwordController=TextEditingController(text: '23456789');

  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(

            crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    SizedBox(height: height*.03,),
                  Image.asset(AppAssets.appVerticalLogo,height: height*.20,),
                    SizedBox(height: height*.03,),
                    Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            CoustomFormFiled(hintText: 'Email',prifexicon : Icon(Icons.person,color: AppColors.gray,

                            ),controller: emailController,
                              keyBordTyype: TextInputType.emailAddress,

                              validator:   (text) {
                    if(text == null ||text.trim().isEmpty){
                    return 'Please Enter Email';
                    }


                    final bool emailValid =
                    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(text.trim());
                    if(!emailValid){
                      return 'Place Enter Valid Email';
                    }
                    return null;


                    },
                            ),

                            CoustomFormFiled(hintText: 'Passwoard',
                              prifexicon: Icon(Icons.lock,color: AppColors.gray,



                            ),
                              obscureText: true,
                              obscuringCharacter:'*',
                              controller: passwordController,
                              validator: (text) {
                              if(text == null ||text.trim().isEmpty){
                                return 'Please Enter Passwoard';
                              }
                              if(text.length < 6){
                                return 'Passower must be at least 6 char';
                              }
                              return null;


                              },

                              suffixIcon: InkWell(
                                onTap: () {
                                  print('object');
                                },
                                child: Icon(Icons.visibility,color:  AppColors.gray,

                                ),
                              ),


                            ),
                            TextButton(onPressed: () {

                            },

                                child:

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text('Forget Passowrd?',style: AppStyle.bold16blue.copyWith(
                                      decoration:TextDecoration.underline,
                                      decorationColor: AppColors.primarylight,



                                    ), ),
                                  ],
                                )),



                            CoustomElevatedBoutton(onpressed: () {
                                   login();
                            },
                                bouttontext: 'Login'
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Don’t Have Account ?',style: AppStyle.bold16black,

                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context).pushNamed(AppRoutes.registerRoutename);
                                  },
                                  child: Text('Create Account',style: AppStyle.bold16blue.copyWith(
                                      decoration: TextDecoration.underline,decorationColor: AppColors.primarylight
                                  )),
                                ),
                              ],
                            ),
                            SizedBox(height: height*.02,),
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    thickness: 2,
                                    indent: width*.10,
                                    endIndent: width*.04,
                                    color: AppColors.primarylight,
                                  ),
                                ),
                                Text('Or'),
                                Expanded(
                                  child: Divider(
                                    thickness: 2,
                                    indent: width*.04,
                                    endIndent: width*.10,
                                    color: AppColors.primarylight,
                                  ),
                                )
                              ],
                            ),

SizedBox(height: height*.03,),
                            Container(
                              width: double.infinity,
margin: EdgeInsets.symmetric(
  horizontal: width*.03,
  vertical: height*.02,
),
                              padding: EdgeInsets.symmetric(
                                  vertical: height*0.02,
                                  horizontal: width*0.02


                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20)
                                ,color: Colors.transparent,
                                border: Border.all(
                                  color: AppColors.primarylight
                                )
                              ),

                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                               Image.asset(AppAssets.googleicon),
                                  SizedBox(width: width*.02,),
                                  Text('Login With Google',style:
                                  AppStyle.bold20primry,),

                                ],
                              ),

                            )
                          ],
                        )),



                  ],
                ),
          ),
      ),
    );



  }

  void login(){
if(formKey.currentState?.validate()==true){
Navigator.of(context).pushReplacementNamed(AppRoutes.homeRoutename);
}
  }
}
