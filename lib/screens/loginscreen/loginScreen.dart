
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/otp/otpScreen.dart';
import 'package:whatsapp_clone/widgets/uiHelper.dart';

class loginScreen extends StatefulWidget {
  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  TextEditingController phoneController = TextEditingController();
  String selectedCountry = "India";

  List<String>Countries=[
    "India",
    "America",
    "Africe",
    "Italy",
    "Russia"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 80),
            uiHelper.CustomText(text: 'Enter your phone number', height: 20,color: Color(0XFF00A884),fontweight: FontWeight.bold),
            SizedBox(height: 30),
            uiHelper.CustomText(text: 'Whatsapp will need to verifly your phone', height: 20),
            uiHelper.CustomText(text: 'number. Carrier changes may apply.', height: 20),
            uiHelper.CustomText(text: "Whats's my number?", height: 20,color: Color(0XFF00A884)),
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.only(left: 60,right: 60),
              child: DropdownButtonFormField<String>(
                items: Countries.map((String country){
                return DropdownMenuItem<String>(
                  child: Text(country.toString()),
                  value: country,);
              }).toList(), onChanged: (value){
                setState(() {
                  selectedCountry = value!;
                });
              },value: selectedCountry,decoration: InputDecoration(enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884))),focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884)))),),

            ),
          SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 50,
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    enabledBorder:UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884))),focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884))),
                    hintText: "+91",
                  ),
                ),
              ),
              SizedBox(width: 5),
              SizedBox(width: 250,
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884)),),focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0XFF00A884)),),),),),
            ],
          )],
          
        ),
        
      ),
      floatingActionButton: uiHelper.CustomButon(callback: (){
        login(phoneController.text.toString());
      }, buttonname: 'Next'),floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
  login(String phonenumber){
    if(phonenumber ==""){
      return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter your phone number',style: TextStyle(fontSize: 20),),backgroundColor:Color(0XFF00A884),));
    }
    else{
      Navigator.push(context, MaterialPageRoute(builder: (context) => otpScreen(phonenumber: phonenumber,)));
    }
  }
}
