import 'package:flutter/material.dart';
import 'home.dart';
import 'select_field.dart';
import 'utils.dart';

import 'utils.dart';



class Get_Name extends StatefulWidget {
  const Get_Name({Key? key}) : super(key: key);

  @override
  State<Get_Name> createState() => _Get_NameState();
}

class _Get_NameState extends State<Get_Name> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: primary,
      body: Column(
        children: [
          App_Corner(),
          Image.asset(
            'assets/obname.png',
            height: MediaQuery.of(context).size.height*0.30,
          ),
          General_text(text: 'Enter Your Name!'),
          SizedBox(height: MediaQuery.of(context).size.height*0.02,),
          General_TextField(hint: "Enter Name"),
          SizedBox(height: MediaQuery.of(context).size.height*0.04,),
          General_Button(text: "Start Shopping", onPressed: (){
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => Home_Page(),
              ),
            );

          })

        ],
      ),
    );
  }
}
