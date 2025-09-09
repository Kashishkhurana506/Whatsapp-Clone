
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/home/calls/callScreen.dart';
import 'package:whatsapp_clone/screens/home/camera/cameraScreen.dart';
import 'package:whatsapp_clone/screens/home/chats/chatScreen.dart';
import 'package:whatsapp_clone/screens/home/status/statusScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class homeScreen extends StatelessWidget {
  const homeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(tabs: [
            Tab(icon: Icon(Icons.camera_alt),),
            Tab(text: 'CHATS',),
            Tab(text: 'STATUS',),
            Tab(text: 'CALLS',),

          ],indicatorColor: Colors.white,),
          toolbarHeight: 100,
          title: uiHelper.CustomText(text: 'Whatsapp', height: 25,color: Colors.white),
          actions: [Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(onPressed: (){}, icon: Image.asset("assets/images/Search.png")),
          )],
        ),
        body: TabBarView(children:[
          cameraScreen(),
          chatScreen(),
          statusScreen(),
          callScreen(),
        ]
        ),
      ),
    );
  }
}
