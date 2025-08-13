import 'dart:io';

import 'package:flutter/material.dart';
import 'productview.dart';
import 'utils.dart';
import 'package:motion_tab_bar_v2/motion-tab-controller.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';



class Cart extends StatefulWidget {
  MotionTabBarController controller;

  Cart({Key? key,required this.controller}) : super(key: key);

  @override
  State<Cart> createState() => _Cart();
}

class _Cart extends State<Cart> {

  final List OrdersMadelist = [
    ["Spice",  "https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000","50","12"],
    [ "Textile",  "https://nationaltoday.com/wp-content/uploads/2022/01/National-Textiles-Day-1200x834.jpg","50","12"],
    ["Jewelery",   "https://manubhai.in/SocialMedia/post_artworks/TT-01-24Feb2023.jpg","50","12"],
    ["Wood", "https://housing.com/news/wp-content/uploads/2023/04/What-is-timber-wood-and-which-are-the-best-types-f.jpg","50","12"],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg","50","12"],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528","50","12"],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png","50","12"],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg","50","12"],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg","50","12"],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528","50","12"],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png","50","12"],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg","50","12"],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg","50","12"]

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primary,
        leading:
        Padding(

          padding: const EdgeInsets.only(left:20.0),
          child: GestureDetector(
              onTap: (){
                widget.controller.index=0;
              },
              child: Image.asset('assets/appbar.png')),
        ),
        title: General_text(text: "EC - CONNECT",size:20,clr: secondary,),

      ),
      //backgroundColor: primary,
      body: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 15.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.80,
                      child: Material(
                        elevation: 3,
                        borderRadius: BorderRadius.circular(15),
                        child: TextField(
                          autofocus: false,
                          decoration: InputDecoration(
                              suffixIcon: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.search,
                                  color: Colors.black,
                                ),
                              ),
                              filled: true,
                              hintText: 'Search Products',
                              hintStyle: TextStyle(
                                  color: Colors.grey, fontWeight: FontWeight.bold),
                              fillColor: Color(0xffFFFFFF),
                              enabledBorder: OutlineInputBorder(
                                borderSide:
                                BorderSide(color: Colors.white, width: 1.0),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              )),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notifications_active,
                        size: 30,
                      ))
                ],
              ),
              SizedBox(height: 10,),
              General_text(text: "  MY Cart",),

              GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProductView()),
                  );
                },
                child: ListView.builder(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: OrdersMadelist.length,
                    itemBuilder: (BuildContext context, int index) {
                      return productslist(name: OrdersMadelist[index][0], image: OrdersMadelist[index][1], price: OrdersMadelist[index][3], onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ProductView()),
                        );
                      },);
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}