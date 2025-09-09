import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp_clone/screens/home/homeScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class profileScreen extends StatefulWidget {
  @override
  State<profileScreen> createState() => _profileScreenState();
}

class _profileScreenState extends State<profileScreen> {
  TextEditingController nameController = TextEditingController();
  File? pickedImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 80),
            uiHelper.CustomText(
              text: 'Profile info',
              height: 20,
              color: Color(0XFF00A884),
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 30),
            uiHelper.CustomText(
              text: 'Please provide your name and optional',
              height: 17,
              fontweight: FontWeight.w700,
            ),
            uiHelper.CustomText(
              text: 'profile photo',
              height: 17,
              fontweight: FontWeight.w700,
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                _openBottom(context);
              },
              child: CircleAvatar(
                radius: 75,
                backgroundColor: Color(0XFFD9D9D9),
                child: pickedImage == null? Image.asset(
                  'assets/images/camera.png',
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ) : ClipOval(
                  child: Image.file(pickedImage!,width: 150,height: 150,fit: BoxFit.cover,),
                )
              ),
            ),
            SizedBox(height: 30),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 280,
                  child: TextField(
                    keyboardType: TextInputType.name,
                    controller: nameController,
                    decoration: InputDecoration(
                      hintText: 'Type your name',
                      helperStyle: TextStyle(color: Color(0XFF5E5E5E)),
                      border: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF05AA82)
                      )),
                      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF05AA82))),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF05AA82)))
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                SizedBox(
                  height: 40,
                  width: 40,
                  child: Image.asset("assets/images/smile.png"),
                )

              ],
            )
          ],
        ),
        ),

      floatingActionButton: uiHelper.CustomButon(
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => homeScreen()),
          );
        },
        buttonname: 'Next',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  _openBottom(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 200,
          height: 200,
          child: Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Column(mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.camera_alt,
                            size: 40,
                            color: Colors.grey,
                          ),
                          onPressed: () async{
                            Navigator.pop(context);
                            await _pickImage(ImageSource.camera);
                          },
                        ),
                        Text('Camera'),
                      ],
                    ),
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.image, size: 40),
                          color: Colors.grey,
                          onPressed: () async {
                            Navigator.pop(context);
                            await _pickImage(ImageSource.gallery);
                          },
                        ),
                        Text('Gallery'),
                      ],
                    )

                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _pickImage(ImageSource imagesource) async {
    try {
      final photo = await ImagePicker().pickImage(source: imagesource);
      if (photo == null) return;
      final tempimage = File(photo.path);
      setState(() {
        pickedImage = tempimage;
      });
    } catch (ex) {
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ex.toString()),
          backgroundColor: Color(0XFF00A884),
        ),
      );
    }
  }
}
