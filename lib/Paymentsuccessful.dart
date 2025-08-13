import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sihbuyer/utils.dart';

class Paymentsucessful extends StatefulWidget {
  const Paymentsucessful({Key? key}) : super(key: key);

  @override
  State<Paymentsucessful> createState() => _PaymentsucessfulState();
}

class _PaymentsucessfulState extends State<Paymentsucessful> {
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
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              General_text(text: "Payment Successful",size: 30,clr: secondary,),
            Padding(
              padding: EdgeInsets.fromLTRB(7,10 , 7,0),
              child: Expanded(
                child: Text(
                  'Your Payment has been Proceeded! Details of the transaction are included below',textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                  softWrap: false,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis, //new
                ),),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(50,10,50,10),
              child: Divider(
                thickness: 2,
              ),
            ),
            General_text(text: "Transaction Number :8815645904",size: 18,clr: secondary,),
            SizedBox(height: 50,),
            Padding(
              padding: const EdgeInsets.fromLTRB(25,0,20,0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  General_text(text: "TOTAL AMOUNT PAIN",size: 15,clr: Colors.black,),
                  General_text(text: " ₹156",size: 16,clr: secondary,),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(25,5,25,0),
              child: Divider(
                thickness: 2,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(25,0,20,0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  General_text(text: "PAID BY",size: 15,clr: Colors.black,),
                  General_text(text: "GOOGLE PAY",size: 16,clr: secondary,),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(25,5,25,0),
              child: Divider(
                thickness: 2,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                General_text(text: "TRANSACTION DATE",size: 15,clr: Colors.black,),
                General_text(text: "22 aug 2002",size: 16,clr: secondary,),
                General_text(text: "12:24 AM",size: 16,clr: secondary,),
              ],
            ),
          ],
        ),
      )
    );
  }
}
