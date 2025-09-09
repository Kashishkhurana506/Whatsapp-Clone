
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class callScreen extends StatelessWidget {

  var callContent = [
  {"name" : "Ritik",
  "image": "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/474596887_1624127164884726_1992294591318771400_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=hyq-SHkrXOwQ7kNvwFAH9d2&_nc_oc=AdkGNWCEgaJuCyl5ruujxqP7wq0BOaIXGIv2rymxUPYHBZUIPSOahIBzJXPVtsClWX_kHRMhTLGjhc-Gj7f4S27F&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=rYoXIp2hDEV6O33b0ad7cw&oh=00_AfSKfiUuoxucP9LYQW5lEmxr8K3GI3KwU4og_KcuJOO-ZQ&oe=688E7088",
  "calltime" : "15 min ago"
},
    {"name" : "Saksham",
      "image": "https://scontent.fixc4-1.fna.fbcdn.net/v/t39.30808-6/469143192_2102808536802959_6214130628109379840_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=127cfc&_nc_ohc=6_4XjLhTir0Q7kNvwGYErla&_nc_oc=AdmqKWgHG3k6OnaEfzXTonCWnaKZwp0y41LkUNnv5AfV4FAECxaoVsekZV5b46b7DW-8CCoIKx-s5eGpWuJdG0sd&_nc_zt=23&_nc_ht=scontent.fixc4-1.fna&_nc_gid=HD2TIxR_6b7kvLO5FvJYDw&oh=00_AfSZtY72ESv21tlaVmKk2AIbV_dyWic6iImDoFnuJJhGqw&oe=688E6063",
      "calltime" : "4 hours ago"
    },
    {"name" : "Aniket",
      "image": "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/480201464_2608116672907627_4590254505144763690_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=127cfc&_nc_ohc=tO5MzntJLOIQ7kNvwHYOKuv&_nc_oc=AdnTuniVOa0CpIqoVLgXb6lJW7poODD5CK3QsADVZ4ueAW_8rglj086uGn1lhW2ebUqxtWHo97MnUoU3bghyfPaD&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=bQ-C5xrsmRouafoXXahprw&oh=00_AfSGghKp0K3Q-xFlpeGL8ozUsED2CfdUp-rQ0f_xRBrCGQ&oe=688E484B",
      "calltime" : "1 day ago"
    },
    {"name" : "Aniket",
      "image": "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/480201464_2608116672907627_4590254505144763690_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=127cfc&_nc_ohc=tO5MzntJLOIQ7kNvwHYOKuv&_nc_oc=AdnTuniVOa0CpIqoVLgXb6lJW7poODD5CK3QsADVZ4ueAW_8rglj086uGn1lhW2ebUqxtWHo97MnUoU3bghyfPaD&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=bQ-C5xrsmRouafoXXahprw&oh=00_AfSGghKp0K3Q-xFlpeGL8ozUsED2CfdUp-rQ0f_xRBrCGQ&oe=688E484B",
      "calltime" : "2 day ago"
    },
    {"name" : "Saksham",
      "image": "https://scontent.fixc4-1.fna.fbcdn.net/v/t39.30808-6/469143192_2102808536802959_6214130628109379840_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=127cfc&_nc_ohc=6_4XjLhTir0Q7kNvwGYErla&_nc_oc=AdmqKWgHG3k6OnaEfzXTonCWnaKZwp0y41LkUNnv5AfV4FAECxaoVsekZV5b46b7DW-8CCoIKx-s5eGpWuJdG0sd&_nc_zt=23&_nc_ht=scontent.fixc4-1.fna&_nc_gid=HD2TIxR_6b7kvLO5FvJYDw&oh=00_AfSZtY72ESv21tlaVmKk2AIbV_dyWic6iImDoFnuJJhGqw&oe=688E6063",
      "calltime" : "4 hours ago"
    },
    {"name" : "Aniket",
      "image": "https://scontent.fixc4-5.fna.fbcdn.net/v/t39.30808-6/480201464_2608116672907627_4590254505144763690_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=127cfc&_nc_ohc=tO5MzntJLOIQ7kNvwHYOKuv&_nc_oc=AdnTuniVOa0CpIqoVLgXb6lJW7poODD5CK3QsADVZ4ueAW_8rglj086uGn1lhW2ebUqxtWHo97MnUoU3bghyfPaD&_nc_zt=23&_nc_ht=scontent.fixc4-5.fna&_nc_gid=bQ-C5xrsmRouafoXXahprw&oh=00_AfSGghKp0K3Q-xFlpeGL8ozUsED2CfdUp-rQ0f_xRBrCGQ&oe=688E484B",
      "calltime" : "1 day ago"
    },
    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [SizedBox(height: 20,),
        Row(children: [SizedBox(width: 20,),
        uiHelper.CustomText(text: "Recent", height: 20)],),
          Expanded(
            child: ListView.builder(itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(callContent[index]["image"].toString()),),
                title: uiHelper.CustomText(text: callContent[index]["name"].toString(), height: 20,fontweight: FontWeight.bold),
                subtitle: uiHelper.CustomText(text: callContent[index]["calltime"].toString(), height: 12),
                trailing: IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Color(0XFF036A01),)),
              );

            },itemCount: callContent.length,),
          )
        ],

      ),
    );
  }
}
