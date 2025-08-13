import 'package:flutter/material.dart';
import 'select_field.dart';
import 'utils.dart';

import 'get_name.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: primary,
      body: Column(
        children: [
          App_Corner(),
          General_text(text: "Login/Signup"),
          SizedBox(height: 50),
          General_TextField(hint: "Enter Mobile Number"),
          Padding(
            padding: EdgeInsets.only(top: 5,left: MediaQuery.of(context).size.width*0.55),
            child: GestureDetector(
              onTap: (){},
              child: Text("Send OTP"),
            ),
          ),
          General_TextField(hint: "Enter OTP"),
          SizedBox(height: MediaQuery.of(context).size.height*0.08,),
          General_Button(text: "Continue", onPressed: (){
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => Get_Name(),
              ),
            );

          })

        ],
      ),
    );
  }
}