import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/home/status/statusScreen.dart';
import 'package:whatsapp_clone/screens/loginscreen/loginScreen.dart';
import 'package:whatsapp_clone/screens/profile/profileScreen.dart';
import 'package:whatsapp_clone/screens/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0XFF00A884)),
        useMaterial3: false,
      ),
      home: splashScreen(),
    );
  }
}
