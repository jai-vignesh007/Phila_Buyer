import 'package:flutter/material.dart';
import 'package:sihbuyer/Paymentsuccessful.dart';
import 'package:sihbuyer/Profile.dart';
import 'package:sihbuyer/productview.dart';
import 'onboard.dart';
import 'paymentmode.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      ),
      home:Onbording(),
    );
  }
}