
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/home/contact/contactScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class chatScreen extends StatelessWidget {
  var arrContent = [

    {
      "images":"https://scontent.fixc4-4.fna.fbcdn.net/v/t39.30808-6/490649100_3789296504548853_8629053905652029454_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=833d8c&_nc_ohc=3V7hPVWHTAwQ7kNvwEnYkje&_nc_oc=AdnBlbPt0kpSlzPNuLuMg4_syzaRRqMlIJUNmFGYqPsGuGW1Il8vgf4rGZv5GyDsRuC9LEXj-EbWJ9OZ-Mqd0TVX&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=xNmfAokUNBwwWW4gtXut5A&oh=00_AfRr3iue7034DW91z3Y-TsgmXLM6512ZmZ5Dd2JEL8ufTw&oe=688E4104",
      "name" : "Kabir",
      "lastmsg" : "bhai phone uthale yaar",
      "time" : "04:30pm",
      "msg" : "10",
    },
    {
      "images":"https://scontent.fixc4-4.fna.fbcdn.net/v/t39.30808-6/454540109_8080152878731758_4340090259364382110_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=CTGqjddfxQYQ7kNvwHfi1KJ&_nc_oc=AdkZ38AnNdnPy5quAJ8_hBeRsry54pklEbfkoeXZ72jxMI_97WvCRs9ZIRo_UEBZ3mH-cgnpyOPiruDMXeFZOOEk&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=uaIx2XqCMUhMYOcZSo9qag&oh=00_AfQ96IxUu_L2AQnTz2FB__nIWdfy1lJemg6qJ36WZYjWbw&oe=688E50E8",
      "name" : "Rishu Bhai",
      "lastmsg" : "mai ghar se nikal gya 10 min tk ajana tu",
      "time" : "02:20pm",
      "msg" : "1",
    },
    {
      "images":"https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/429872409_2062004264162388_4188293348400179429_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=OvcDpe-2rX8Q7kNvwEouFJS&_nc_oc=Adl7KkOc84hwLjykCuaN-2LwNNyopUbXyOPFzmORBmAFhauXc2_4c8I1Up5U3Phl7NS-A8vR5aA2A2-yFX5nPgsw&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=1fFo8_F7jstUay7r-dIlWQ&oh=00_AfS_O8q9dWupUTl-rOiXOIaENn5tHSXd68PIDVyeqoxQ1Q&oe=688E461E",
      "name" : "Vicky Bhai",
      "lastmsg" : "muktsar kab aana hai tune",
      "time" : "01:26pm",
      "msg" : "3",
    },
    {
      "images":"https://scontent.fixc4-4.fna.fbcdn.net/v/t1.6435-9/47384358_1106618462853703_2570094363908505600_n.jpg?_nc_cat=103&ccb=1-7&_nc_sid=5bbf69&_nc_ohc=TZHCxJfO4aEQ7kNvwHF55E5&_nc_oc=AdlfWbIc3pYOuymeNjBinxpSDBxqB-QIV6GYDVQfr7c4rcHDoWejCLmCIX36K1vTdKTJXoe7k5zZSfl7DmTOM7zb&_nc_zt=23&_nc_ht=scontent.fixc4-4.fna&_nc_gid=AHhr3tzY1TWb7KVHfgP_Dg&oh=00_AfS8d2FAaXvJRQPWlb-dg-D47sjIL5IjKLhGA_NRQyjiWA&oe=68AFFDC5",
      "name" : "Vibhor",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },
    {
      "images":"https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/480201464_2608116672907627_4590254505144763690_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=127cfc&_nc_ohc=tO5MzntJLOIQ7kNvwHYOKuv&_nc_oc=AdnTuniVOa0CpIqoVLgXb6lJW7poODD5CK3QsADVZ4ueAW_8rglj086uGn1lhW2ebUqxtWHo97MnUoU3bghyfPaD&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=bQ-C5xrsmRouafoXXahprw&oh=00_AfSGghKp0K3Q-xFlpeGL8ozUsED2CfdUp-rQ0f_xRBrCGQ&oe=688E484B",
      "name" : "Aniket",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },
    {
      "images":"https://scontent.fixc4-2.fna.fbcdn.net/v/t39.30808-6/420013314_3593117004300715_1180031020712847037_n.jpg?stp=cp6_dst-jpg_tt6&_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=eUb_Tatat6MQ7kNvwHxnslQ&_nc_oc=AdkphhMlpt4ybBt-r3bQj8nwMsZmZW-WdYueOPR8kbK8-WIuR107xjETcstYIoI9PppL_mZGdIQBvxrhDDiv0yLS&_nc_zt=23&_nc_ht=scontent.fixc4-2.fna&_nc_gid=CIwIiG0eDIyOD1vu1EfYvA&oh=00_AfRLp0KsCPWUnigZXMj_gttz022xEuhYPLUUhE6rqLt09A&oe=688E4974",
      "name" : "Monu Madaan",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },
    {
      "images":"https://scontent.fixc4-1.fna.fbcdn.net/v/t39.30808-6/469143192_2102808536802959_6214130628109379840_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=127cfc&_nc_ohc=6_4XjLhTir0Q7kNvwGYErla&_nc_oc=AdmqKWgHG3k6OnaEfzXTonCWnaKZwp0y41LkUNnv5AfV4FAECxaoVsekZV5b46b7DW-8CCoIKx-s5eGpWuJdG0sd&_nc_zt=23&_nc_ht=scontent.fixc4-1.fna&_nc_gid=HD2TIxR_6b7kvLO5FvJYDw&oh=00_AfSZtY72ESv21tlaVmKk2AIbV_dyWic6iImDoFnuJJhGqw&oe=688E6063",
      "name" : "Saksham",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },
    {
      "images":"https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/310860347_2919583721677933_8972673160548124094_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=cza8ngFpDqoQ7kNvwEiybds&_nc_oc=AdnoDRNQGT8VdY5jYYs8muUUseznsST46lLv7FwfQBgItDbWxstH6juqCwE3_5B746hbLL0EEsE-2ybGhTRPup1s&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=0Cg3OPbppT2AGnzGGDBg1A&oh=00_AfS3Oob3QRt2pJg6WEf5ypIjUpowztxT6AnCUgPdO1srYg&oe=688E5A97",
      "name" : "Nannu",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },
    {
      "images":"https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/474596887_1624127164884726_1992294591318771400_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=hyq-SHkrXOwQ7kNvwFAH9d2&_nc_oc=AdkGNWCEgaJuCyl5ruujxqP7wq0BOaIXGIv2rymxUPYHBZUIPSOahIBzJXPVtsClWX_kHRMhTLGjhc-Gj7f4S27F&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=rYoXIp2hDEV6O33b0ad7cw&oh=00_AfSKfiUuoxucP9LYQW5lEmxr8K3GI3KwU4og_KcuJOO-ZQ&oe=688E7088",
      "name" : "Ritik",
      "lastmsg" : "kya haal hai",
      "time" : "01:15pm",
      "msg" : "2",
    },


  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [ SizedBox(height: 10,),Expanded(

          child: ListView.builder(itemBuilder: (context, index){
            return ListTile(leading: CircleAvatar(radius: 40,backgroundImage: NetworkImage(arrContent[index]["images"].toString()),),
              title: uiHelper.CustomText(text: arrContent[index]["name"].toString(), height: 20,fontweight: FontWeight.bold),
              subtitle: uiHelper.CustomText(text: arrContent[index]["lastmsg"].toString(), height: 18,color: Color(0XFF889095)),
              trailing: Column(mainAxisAlignment: MainAxisAlignment.center,children: [
                uiHelper.CustomText(text: arrContent[index]["time"].toString(), height: 12,color: Color(0XFF026500)),
                CircleAvatar(radius: 15,backgroundColor: Color(0XFF036A01),child: uiHelper.CustomText(text: arrContent[index]["msg"].toString(), height: 20,color: Colors.white),)
              ],),);

          },itemCount: arrContent.length,),
        ),   ]
      ),
      floatingActionButton: GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => contactScreen()));
        },
        child: CircleAvatar(radius: 30,backgroundColor: Color(0XFF036A01),
        child: Image.asset("assets/images/chatlogo.png"),),
      ),
    );
  }
}
