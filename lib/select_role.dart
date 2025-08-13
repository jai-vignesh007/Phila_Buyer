import 'package:flutter/material.dart';
import 'login.dart';
import 'utils.dart';

class Select_Role extends StatefulWidget {
  const Select_Role({Key? key}) : super(key: key);

  @override
  State<Select_Role> createState() => _Select_RoleState();
}

class _Select_RoleState extends State<Select_Role> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: Column(
        children: [
          App_Corner(),
          General_text(text: "Select Your Role!"),
          Padding(
            padding: EdgeInsets.only(top:MediaQuery.of(context).size.height*0.08),
            child: Column(
              children: [
                General_Button(text: "Supplier", onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Login(),
                    ),
                  );
                }),
                General_Button(text: "Manufacturer", onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Login(),
                    ),
                  );
                }),
                General_Button(text: "Packager", onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Login(),
                    ),
                  );
                }),
              ],
            ),
          )
        ],
      ),
    );
  }
}