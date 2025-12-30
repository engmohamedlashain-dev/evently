import 'package:evently/ui/home/tabs/home/event_item.dart';
import 'package:evently/ui/home/tabs/home/tabbar_listview.dart';
import 'package:evently/ui/widget/coustom_elevated_boutton.dart';
import 'package:evently/ui/widget/coustom_form_filed.dart';
import 'package:evently/util/app_assets.dart';
import 'package:evently/util/app_colors.dart';
import 'package:evently/util/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'date_time_widget.dart';
class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectIndex=0;
  TextEditingController titleController=TextEditingController();

  TextEditingController descrabtionController=TextEditingController();
  DateTime? selectedDate;
  @override
  Widget build(BuildContext context) {

    List<String> listEventTabs=[

      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthDay,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.exhabition,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,

    ];
    List<Widget> listImages=[


      Image.asset(AppAssets.eventSport,),
      Image.asset(AppAssets.eventBirthday,),
      Image.asset(AppAssets.eventGaming,),
      Image.asset(AppAssets.eventehabition,),

      Image.asset(AppAssets.eventBookingClub,),
      Image.asset(AppAssets.eventHoliday,),
      Image.asset(AppAssets.eventeeating,),
    ];
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppColors.primarylight
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title:Text('Add Event',style: AppStyle.bold20primry,),

      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: width*.04,
          vertical: height*.03,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              ClipRRect(
                child: listImages[selectIndex],
          
          
                borderRadius: BorderRadius.circular(16),
              ),
          SizedBox(height: height*.02,),
          
              SizedBox(height: height*.05,child:ListView.separated(
                scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: width*.01
                        ),
          
          
                        child: InkWell(
                            onTap: () {
          
                              selectIndex=index;
                              setState(() {
          
                              });
                            },
                            child: Container(
          
                              child:
          
                              TabbarListview(
                                isSelect: selectIndex == index,
                                borderColor: AppColors.primarylight,
                                eventName: listEventTabs[index],
                                selectedngcolor: AppColors.primarylight,
                                seletedtextStyle:Theme.of(context).textTheme.headlineSmall!,
                                unseletedtextStyle: Theme.of(context).textTheme.headlineMedium!,
          
          
                              ),
                            ),
                        )
                    );
                  },
                  separatorBuilder: (context, index) {
                    return  SizedBox();
                  },
                  itemCount: listEventTabs.length) ,
                  
              ),
              SizedBox(height: height*.01),
              Text('Title',style: AppStyle.medium16black,),
              CoustomFormFiled(controller: titleController,
              prifexicon: Icon(Icons.edit_note),
              hintText:'Event Title' ,),
              Text('Title',style: AppStyle.medium16black,),
              CoustomFormFiled(controller: descrabtionController,
                maxline: 4,

                hintText:'Event Description' ,),
              SizedBox(height: height*.02),
              DateTimeWidget(
onPressed: choseedate,
                icondateortime: Icon(Icons.calendar_month_outlined),

                eventDateOrTime: 'Event Date',
                choseDateOrTime: selectedDate == null
                    ? 'Choose Date'
                    : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',

                )   ,

              DateTimeWidget(
                onPressed: choseetime,
                icondateortime: Icon(Icons.timer_outlined),
                eventDateOrTime: 'Event Time',
              choseDateOrTime: 'Chose Time',

              )   ,



              SizedBox(height: height*.02),
              Text('Location',style: AppStyle.medium16black,),
              SizedBox(height: height*.02),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primarylight
                  ),
                ),
              child:   Padding(
                padding:  EdgeInsets.symmetric(
                  vertical: height*.02,
                  horizontal: width*.03

                ),
                child: Row(

                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding:EdgeInsets.symmetric(
                    horizontal:  width*.03,
                          vertical: height*.01

                ),
                          decoration: BoxDecoration(
                         color: AppColors.primarylight,
                            borderRadius: BorderRadius.circular(5)
                          ),
                          child: Icon(Icons.my_location_outlined,color: AppColors.white,size: 30,)
                      ),
                      Text('Choose Event Location',style: AppStyle.medium16primary,),
                      Icon(Icons.arrow_forward_ios_rounded,color: AppColors.primarylight,)

                    ],
                  ),
              ),

              ),
          CoustomElevatedBoutton(onpressed:  addevevt , bouttontext: 'Add Event')

            ],
          ),
        ),
      ),
    );
  }

  void addevevt() {
    print('add event');
  }

  void choseedate() async{
   var choseedate = await showDatePicker(
     context: context,
       initialDate: DateTime.now(),
       firstDate:  DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
   );
   selectedDate=choseedate;
   setState(() {

   });
  }
  void choseetime() {
    print('choseetime');
  }
}
