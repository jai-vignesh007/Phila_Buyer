
import 'package:flutter/material.dart';
import 'package:sihbuyer/Paymentsuccessful.dart';
import 'package:sihbuyer/utils.dart';

class PaymentMode extends StatefulWidget {
  const PaymentMode({Key? key}) : super(key: key);

  @override
  State<PaymentMode> createState() => _PaymentModeState();
}

class _PaymentModeState extends State<PaymentMode> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
      body:  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child:General_text(text:"Payment",size: 25,clr: secondary,)),
          Padding(
            padding: const EdgeInsets.fromLTRB( 20,20,0,5),
            child: General_text(text: "ADDRESS",size: 18),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15,0),
            child: Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(8),
              child:TextField(
                keyboardType: TextInputType.multiline,
                maxLines: 2,
                autofocus: false,
                decoration: InputDecoration(
                    filled: true,
                    hintText:"Address",
                    hintStyle: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold
                    ),
                    fillColor: Color(0xffFFFFFF),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 1.0),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB( 20,20,0,5),
            child: General_text(text: "Select a Payment Method",size: 18),
          ),
          SelectedPayment(),
          General_Button(text: "Proceed Payment", onPressed: ()=>{
          Navigator.push(context, MaterialPageRoute(builder: (context) => Paymentsucessful()),
          )
          })
        ],
      ),
    );
  }
}

enum PaymentMethod { GooglePay, CashonDelivery,NetBanking,CreditorDebit }

class SelectedPayment extends StatefulWidget {
  const SelectedPayment({super.key});

  @override
  State<SelectedPayment> createState() => _SelectedPayment();
}

class _SelectedPayment extends State<SelectedPayment> {
  PaymentMethod? _method = PaymentMethod.GooglePay;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: RadioListTile<PaymentMethod>(
              title: const Text('Google Pay'),
              value: PaymentMethod.GooglePay,
              groupValue: _method,
              onChanged: (PaymentMethod? value) {
                setState(() {
                  _method = value;
                });
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: RadioListTile<PaymentMethod>(
              title: const Text('Credit/Debit'),
              value: PaymentMethod.CreditorDebit,
              groupValue: _method,
              onChanged: (PaymentMethod? value) {
                setState(() {
                  _method = value;
                });
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: RadioListTile<PaymentMethod>(
              title: const Text('Cash on Delivery/Pay on Delivery'),
              value: PaymentMethod.CashonDelivery,
              groupValue: _method,
              onChanged: (PaymentMethod? value) {
                setState(() {
                  _method = value;
                });
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
          child: Material(
            elevation: 5,
            borderRadius: BorderRadius.circular(10),
            child: RadioListTile<PaymentMethod>(
              title: const Text('NetBanking'),
              value: PaymentMethod.NetBanking,
              groupValue: _method,
              onChanged: (PaymentMethod? value) {
                setState(() {
                  _method = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}
