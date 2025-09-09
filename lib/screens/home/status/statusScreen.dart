
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class statusScreen extends StatelessWidget {

  var statusContent = [
    {
      "img": "https://scontent.fixc4-4.fna.fbcdn.net/v/t1.6435-9/47384358_1106618462853703_2570094363908505600_n.jpg?_nc_cat=103&ccb=1-7&_nc_sid=5bbf69&_nc_ohc=TZHCxJfO4aEQ7kNvwHF55E5&_nc_oc=AdlfWbIc3pYOuymeNjBinxpSDBxqB-QIV6GYDVQfr7c4rcHDoWejCLmCIX36K1vTdKTJXoe7k5zZSfl7DmTOM7zb&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=AHhr3tzY1TWb7KVHfgP_Dg&oh=00_AfS8d2FAaXvJRQPWlb-dg-D47sjIL5IjKLhGA_NRQyjiWA&oe=68AFFDC5",
      "name" : "Vibhor",
      "statustime" : "2 min ago"
    },
    {
      "img" : "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/429872409_2062004264162388_4188293348400179429_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=OvcDpe-2rX8Q7kNvwEouFJS&_nc_oc=Adl7KkOc84hwLjykCuaN-2LwNNyopUbXyOPFzmORBmAFhauXc2_4c8I1Up5U3Phl7NS-A8vR5aA2A2-yFX5nPgsw&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=1fFo8_F7jstUay7r-dIlWQ&oh=00_AfS_O8q9dWupUTl-rOiXOIaENn5tHSXd68PIDVyeqoxQ1Q&oe=688E461E",
      "name" : "Vicky Bhai",
      "statustime" : "7 min ago",
    },
    {
      "img" : "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/310860347_2919583721677933_8972673160548124094_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=cza8ngFpDqoQ7kNvwEiybds&_nc_oc=AdnoDRNQGT8VdY5jYYs8muUUseznsST46lLv7FwfQBgItDbWxstH6juqCwE3_5B746hbLL0EEsE-2ybGhTRPup1s&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=0Cg3OPbppT2AGnzGGDBg1A&oh=00_AfS3Oob3QRt2pJg6WEf5ypIjUpowztxT6AnCUgPdO1srYg&oe=688E5A97",
      "name" : "Nannu",
      "statustime" : "11 min ago"
    },

    {
      "img" : "https://scontent.fixc4-4.fna.fbcdn.net/v/t39.30808-6/490649100_3789296504548853_8629053905652029454_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=833d8c&_nc_ohc=3V7hPVWHTAwQ7kNvwEnYkje&_nc_oc=AdnBlbPt0kpSlzPNuLuMg4_syzaRRqMlIJUNmFGYqPsGuGW1Il8vgf4rGZv5GyDsRuC9LEXj-EbWJ9OZ-Mqd0TVX&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=xNmfAokUNBwwWW4gtXut5A&oh=00_AfRr3iue7034DW91z3Y-TsgmXLM6512ZmZ5Dd2JEL8ufTw&oe=688E4104",
      "name" : "Kabir",
      "statustime" : "15 min ago",
    },
    {
      "img" : "https://scontent.fixc4-4.fna.fbcdn.net/v/t39.30808-6/454540109_8080152878731758_4340090259364382110_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=CTGqjddfxQYQ7kNvwHfi1KJ&_nc_oc=AdkZ38AnNdnPy5quAJ8_hBeRsry54pklEbfkoeXZ72jxMI_97WvCRs9ZIRo_UEBZ3mH-cgnpyOPiruDMXeFZOOEk&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=uaIx2XqCMUhMYOcZSo9qag&oh=00_AfQ96IxUu_L2AQnTz2FB__nIWdfy1lJemg6qJ36WZYjWbw&oe=688E50E8",
      "name" : "Rishu Bhai",
      "statustime" : "1 hour ago",
    },



  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [SizedBox(height: 30,),
        Row(children: [
          SizedBox(width: 20,),
          uiHelper.CustomText(text: "Status", height: 20)
        ],),
          SizedBox(height: 10,),
          ListTile(
            leading: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Stack(
                children:[
                  CircleAvatar(radius: 20,
                    backgroundImage: NetworkImage("https://static.vecteezy.com/system/resources/previews/036/280/651/non_2x/default-avatar-profile-icon-social-media-user-image-gray-avatar-icon-blank-profile-silhouette-illustration-vector.jpg"),
                  ),
                  Positioned(
                    bottom: 0,right: 0,
                    child: CircleAvatar(backgroundColor: Color(0XFF036A01),
                      radius: 8,
                      child: Icon(Icons.add,color: Colors.white,size: 12,),
                    ),
                  )
                ]
              ),
            ),
            title: uiHelper.CustomText(text: 'My Status', height: 20),
            subtitle: uiHelper.CustomText(text: "Tap to add status", height: 15),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              uiHelper.CustomText(text: 'Recent Updates', height: 12),
              Icon(Icons.arrow_drop_down,color: Color(0XFF036A01),)
            ],),
          ),
          Expanded(
            child: ListView.builder(itemBuilder: (context, index){
              return ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(statusContent[index]["img"].toString()),),
                title: uiHelper.CustomText(text: statusContent[index]["name"].toString(), height: 20,fontweight: FontWeight.bold),
                subtitle: uiHelper.CustomText(text: statusContent[index]["statustime"].toString(), height: 12),
              );
            },itemCount: statusContent.length,),
          )

      ],)
    );
  }
}
