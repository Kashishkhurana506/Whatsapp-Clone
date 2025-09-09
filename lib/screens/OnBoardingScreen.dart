
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/loginscreen/loginScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [CircleAvatar(radius: 150,backgroundImage: AssetImage("assets/images/scanlogo.png")),
          SizedBox(height: 30),
            uiHelper.CustomText(text: 'Welcome to Whatsapp', height: 28,fontweight: FontWeight.w700),
            SizedBox(height: 20,),
            Row(mainAxisAlignment: MainAxisAlignment.center,children: [
              uiHelper.CustomText(text: 'Read out ', height: 16),
              uiHelper.CustomText(text: 'Privacy Policy.', height: 16,color: Color(0XFF0C42CC)),
              uiHelper.CustomText(text: "Tap 'Agree and continue'", height: 16),
            ],),SizedBox(height: 5,),
            Row(mainAxisAlignment: MainAxisAlignment.center,children: [uiHelper.CustomText(text: 'to accept the ', height: 16),
              uiHelper.CustomText(text: 'Teams of Service.', height: 16,color: Color(0XFF0C42CC))],)

          ]
        ),
      ),
      floatingActionButton: uiHelper.CustomButon(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => loginScreen()));
      }, buttonname: 'Agree and Continue'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
