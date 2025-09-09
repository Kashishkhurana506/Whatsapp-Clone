
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsapp_clone/main.dart';
import 'package:whatsapp_clone/screens/OnBoardingScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Onboardingscreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [Image.asset("assets/images/whatsapp.png",height: 90,width: 150,),
            SizedBox(height: 15,),
            uiHelper.CustomText(text: 'Whatsapp', height: 22,fontweight: FontWeight.bold)],
          ),
        ),
      ),
    );
  }
}
