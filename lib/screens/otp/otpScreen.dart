
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/profile/profileScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class otpScreen extends StatelessWidget {
  String phonenumber;
  otpScreen({ required this.phonenumber});
  TextEditingController otpController1 = TextEditingController();
  TextEditingController otpController2 = TextEditingController();
  TextEditingController otpController3 = TextEditingController();
  TextEditingController otpController4 = TextEditingController();
  TextEditingController otpController5 = TextEditingController();
  TextEditingController otpController6 = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 80,),
            uiHelper.CustomText(text: 'Verifying your number', height: 20,color: Color(0XFF00A884),fontweight: FontWeight.bold),
            SizedBox(height: 30,),
            uiHelper.CustomText(text: "You've tried to register +91${phonenumber} ", height: 17,fontweight: FontWeight.w700),
            uiHelper.CustomText(text: "recently. Wait before requesting an sms or a call.", height: 17,fontweight: FontWeight.w700),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              uiHelper.CustomText(text: 'with your code', height: 17,fontweight:FontWeight.w700),
              GestureDetector(onTap: (){
                Navigator.pop(context);
              },
                child: uiHelper.CustomText(text: " Wrong number?", height: 17,color: Color(0XFF00A884),fontweight:FontWeight.w700),)
            ],),
            SizedBox(height: 30,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              uiHelper.CustomContainer(otpController1),SizedBox(width: 10,),
              uiHelper.CustomContainer(otpController2),SizedBox(width: 10,),
              uiHelper.CustomContainer(otpController3),SizedBox(width: 10,),
              uiHelper.CustomContainer(otpController4),SizedBox(width: 10,),
              uiHelper.CustomContainer(otpController5),SizedBox(width: 10,),
              uiHelper.CustomContainer(otpController6),


            ],),
            SizedBox(height: 40,),
            uiHelper.CustomText(text: "Didn't recieve code?", height: 19,color: Color(0XFF00A884),fontweight: FontWeight.w700)
             
          ],
        ),
      ),
      floatingActionButton: uiHelper.CustomButon(callback: (){Navigator.push(context, MaterialPageRoute(builder: (context) => profileScreen()));}, buttonname: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
