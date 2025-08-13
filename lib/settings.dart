import 'package:flutter/material.dart';
import 'utils.dart';
import 'package:motion_tab_bar_v2/motion-tab-controller.dart';

class Settings extends StatefulWidget {
  MotionTabBarController controller;

  Settings({Key? key,required this.controller}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        elevation: 0,
        backgroundColor: primary,
        leading:
        Padding(
          padding: const EdgeInsets.only(left:20.0),
          child: GestureDetector(
              onTap: (){
              },
              child: Image.asset('assets/appbar.png')),
        ),
        title: General_text(text: "EC - CONNECT",size:20,clr: secondary),

      ),
      backgroundColor: primary,
      body: Column(
        children: [
          SizedBox(height: 30,),
          Options(text: "Favourites", onPressed: (){}),
          Options(text: "Notifications", onPressed: (){}),
          Options(text: "App Language", onPressed: (){}),
          Options(text: "Tutorials", onPressed: (){}),
          Options(text: "Invite a Friend", onPressed: (){}),
          Options(text: "Terms and Conditions", onPressed: (){}),
          SizedBox(height: 10,),
          General_Button(text: "Log Out", onPressed: (){},wid: MediaQuery.of(context).size.width*0.6,)
        ],
      ),

    );
  }
}

class Options extends StatelessWidget {
  String text;
  VoidCallback onPressed;
  Options({Key? key,required this.text,required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(

      padding: EdgeInsets.only(left: 20,right: 20,top: 20),
      child: GestureDetector(
        onTap: (){
          onPressed();
        },
        child: Container(
          height: MediaQuery.of(context).size.height*0.068,
          width: double.infinity,

          child: ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0)
              ),

            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(text,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),),
                Icon(Icons.arrow_forward_ios_outlined,color: Colors.black,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
