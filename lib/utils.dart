import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

Color primary = Color(0xffcefad0);
Color secondary = Color(0xff058240);

class productslist extends StatelessWidget {
  String name;
  String arriving_date;
  String delivery_date;
  String price;
  String image;
  String views;
  VoidCallback onPressed;


  productslist({Key? key,required this.name,required this.image,
    this.arriving_date="",required this.price,this.delivery_date="",
    this.views = "",required this.onPressed
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 0),
      child: ElevatedButton(
        onPressed: (){
          onPressed();
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: primary
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 8),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image,
                  width: 150,
                  height: 100,
                  fit: BoxFit.fitWidth,
                ),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(15, 5, 0, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 8),
                            child:General_text(text: name,size: 14,clr: Colors.black,)
                        ),
                        General_text(text: "Rs.${price}",size: 14,clr: Colors.black,),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                          child: arriving_date!=""? Text(
                            'Arrivving: ${arriving_date}',style:  TextStyle(color:secondary),
                          ):delivery_date!=""?Text(
                              'Delivering: ${delivery_date}',style: TextStyle(color:secondary)
                          ):views !=""? Row(
                            children: [
                              Icon(Icons.remove_red_eye_rounded,color: secondary,),
                              Text(" ${views}K",style: TextStyle(color: secondary,fontWeight: FontWeight.bold),)
                            ],
                          )
                              :const Text(""),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios_outlined,
                color: Colors.black,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SimilarProduct extends StatelessWidget {
  String name;
  String price;
  String image;

  SimilarProduct({Key? key,required this.price,required this.image,required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        width: 135,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                image,
                width: 115,
                height: 90,
                fit: BoxFit.fitWidth,
              ),
            ),
           General_text(text: name,size: 13,),
            General_text(text: "₹"+price,size: 17,),
          ],
        ),
      )
    );
  }
}


class General_text extends StatelessWidget {
  String text;
  double size;
  final Color? clr;
  General_text({Key? key,required this.text,this.size = 25,this.clr}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Text(text,style: TextStyle(color: clr==secondary?secondary:clr,fontSize: size,fontWeight: FontWeight.bold),);
  }
}


class General_TextField extends StatelessWidget {
  String hint;
  double radius;
  General_TextField({Key? key,required this.hint,this.radius = 50}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: MediaQuery.of(context).size.height*0.09,
      padding: EdgeInsets.only(left: 40,right: 40,top: 20),
      child: Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(radius),
        child: TextField(
          autofocus: false,
          decoration: InputDecoration(
              filled: true,
              hintText:hint,
              hintStyle: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold
              ),
              fillColor: Color(0xffFFFFFF),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 1.0),
                borderRadius: BorderRadius.circular(radius),

              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
              )
          ),
        ),
      ),
    );
  }
}


class General_Button extends StatelessWidget {
  String text;
  VoidCallback onPressed;
  double wid;
  General_Button({Key? key,required this.text,required this.onPressed,this.wid = 60}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   Container(
      height: 60,
      margin: EdgeInsets.only(left: 40,right: 40,bottom: 20,top: 20),
      width: wid == 60?double.infinity:wid,
      child: ElevatedButton(
        child: Text(
          text,style: TextStyle(color: primary,fontWeight: FontWeight.bold,fontSize: 19),),
        onPressed: () {
          onPressed();
        },
        // textColor: Colors.white
        style: ElevatedButton.styleFrom(
          backgroundColor: secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}


class App_Corner extends StatefulWidget {
  const App_Corner({Key? key}) : super(key: key);

  @override
  State<App_Corner> createState() => _App_CornerState();
}

class _App_CornerState extends State<App_Corner> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      child: Image.asset(
        'assets/appcorner.png',
        height: 180,
      ),
    );
  }
}

class Deals_Container extends StatelessWidget {
  final String link;
  const Deals_Container({required this.link,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height*0.01),
        Expanded(
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),color: Colors.grey,),
            height: 160,
            width: MediaQuery.of(context).size.width*0.45,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(link,fit: BoxFit.cover,)),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(children: [
            Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8),color: Colors.red,),
              height: 25,
              child: Center(child: Text(" 15% off ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),

            ),Text("  Limited time deal")],),
        )
      ],
    );
  }
}


class CartList extends StatelessWidget {
  String name;
  String arriving_date;
  String delivery_date;
  String price;
  String image;
  String views;
  VoidCallback onPressed;


  CartList({Key? key,required this.name,required this.image,
    this.arriving_date="",required this.price,this.delivery_date="",
    this.views = "",required this.onPressed
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 0),
      child: ElevatedButton(
        onPressed: (){
          onPressed();
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: primary
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 8),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image,
                  width: 150,
                  height: 100,
                  fit: BoxFit.fitWidth,
                ),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(15, 5, 0, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 8),
                            child:General_text(text: name,size: 14,clr: Colors.black,)
                        ),
                        General_text(text: "Rs.${price}",size: 14,clr: Colors.black,),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                          child: arriving_date!=""? Text(
                            'Arrivving: ${arriving_date}',style:  TextStyle(color:secondary),
                          ):delivery_date!=""?Text(
                              'Delivering: ${delivery_date}',style: TextStyle(color:secondary)
                          ):views !=""? Row(
                            children: [
                              Icon(Icons.remove_red_eye_rounded,color: secondary,),
                              Text(" ${views}K",style: TextStyle(color: secondary,fontWeight: FontWeight.bold),)
                            ],
                          )
                              :const Text(""),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios_outlined,
                color: Colors.black,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}



